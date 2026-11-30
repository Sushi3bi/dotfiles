# Login shells only, after /etc/zprofile. Its path_helper puts /usr/bin and
# friends ahead of Homebrew; restore our order.
source ~/.zpath
