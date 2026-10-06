let
  adminPublicKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKeb7OYEVYWXIuvyKrUeARMV1Eu7siUgmaIS89Rt9swd secrets@HopeHouseServer.git"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIo0rqolIwrG9+2xM6nQSDmPkEAprLEstESby+KtwoDa super@super-systems"
  ];

  displayKitchenPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPfBGfrv3mBm3ySN/HDhJ6thOzh5MSOrsnpuEa6QvDst root@hub-display-kitchen";
  displayCommonPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE6jODQmWd9IoUvRMtQQMNkuK6JLTByKBtYZ6mWX03bV root@hub-display-common";

  publicKeys = adminPublicKeys ++ [
    displayKitchenPublicKey
    displayCommonPublicKey
  ];
in
{
  # note: comment this before running `agenix -r`
  inherit adminPublicKeys;

  "secrets/root-passwd.age" = {
    inherit publicKeys;
  };
}
