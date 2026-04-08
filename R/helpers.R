#converts seconds to minutes and seconds
format_mmss <- function(seconds) {
  minutes <- floor(seconds / 60)
  remain <- seconds %% 60
  sprintf("%d:%02d", minutes, remain)
}
