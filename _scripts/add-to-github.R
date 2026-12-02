library(kyber)
library(googlesheets4)
library(dplyr)

googlesheets4::gs4_auth("andy@openscapes.org")

participants_sheet <- "17vj6Td8TxV7NFsCB4LzmsN_4YvbRYqLxto4WeoHi_h8"

participants <- read_sheet(participants_sheet) |>
  filter(!is.na(github_username)) |>
  pull(github_username) |>
  tolower()

new_participants <- setdiff(
  participants,
  union(
    tolower(
      list_team_members(
        team = "2026-hackathon-participants",
        org = "esa-earthcode-hackathon"
      )
    ),
    tolower(
      list_team_members(
        team = "2026-hackathon-participants",
        org = "esa-earthcode-hackathon",
        members = "invitations"
      )
    )
  )
)

add_team_members(
  team = "2026-hackathon-participants",
  members = new_participants,
  org = "esa-earthcode-hackathon"
)
