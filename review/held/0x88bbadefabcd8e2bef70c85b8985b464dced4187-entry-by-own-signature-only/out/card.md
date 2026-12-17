[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Accounts with real code can no longer deposit to TantinBridge

Contract: TantinBridge 0x88bbadefabcd8e2bef70c85b8985b464dced4187
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code)

Why this severity: Deposits need the caller's own ECDSA signature; a caller moving to real code loses the path, and nothing is locked.

What happens: TantinBridge deposit moves a caller's tokens or ETH across chains and requires the caller's own ECDSA signature over the recipient. A caller whose account takes real code can no longer deposit; an EIP-7702 delegation keeps working. 24 deposits are recorded and the Bridge it calls is not paused.

What the team can do: Deposit before moving your account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [checkDepositSignature](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) recovers the signer with ECDSA and requires it to equal the caller, passed as sender.
- [deposit](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) rejects a signature that recovers to another account with "recipient signature error"; called by its signer it passes both signature checks and stops at the resource lookup.
- At the block [24 deposits](https://etherscan.io/address/0x88bbadefabcd8e2bef70c85b8985b464dced4187#readContract) are recorded and the Bridge it calls is not paused.
