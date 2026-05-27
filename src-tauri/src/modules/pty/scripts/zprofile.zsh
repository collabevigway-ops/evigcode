# evigcode-shell-integration (zprofile)
#
# See zshenv.zsh for the rationale on the trailing `:`.
{
  _evigcode_user_zdotdir="${EVIGCODE_USER_ZDOTDIR:-$HOME}"
  [ -f "$_evigcode_user_zdotdir/.zprofile" ] && source "$_evigcode_user_zdotdir/.zprofile"
  unset _evigcode_user_zdotdir
}
:
