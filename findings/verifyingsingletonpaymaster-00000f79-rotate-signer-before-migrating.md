---
id: verifyingsingletonpaymaster-00000f79-rotate-signer-before-migrating
format: 2
title: Biconomy paymaster stops sponsoring if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  name: VerifyingSingletonPaymaster
  project: biconomy
  label: 'Biconomy: Verifying Paymaster V1.1.0'
  code: verified
  code_url: https://etherscan.io/address/0x00000f79b7faf42eebadba19acc07cd08af44789#code
  copies: 1
  upgradeable: 'no'
  admin: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifying signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  file: contracts/verifying/VerifyingSingletonPaymaster.sol
  lines:
  - 209
  - 211
  has: hash.toEthSignedMessageHash().recover(paymasterData.signature)
  says: the approval signature is recovered with ECDSA and compared with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result of ecrecover is an invalid signature, on which recover reverts
  for:
  - what
- id: signer
  call: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  fn: verifyingSigner()(address)
  is: '0xC6dAB8652E5E9749523bA948F42d5944584E4e73'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: setter
  source: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  file: contracts/verifying/VerifyingSingletonPaymaster.sol
  line: 132
  has: function setSigner(address _newVerifyingSigner) external payable onlyOwner {
  says: the owner can install a new verifying signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x00000f79b7faf42eebadba19acc07cd08af44789'
  fn: owner()(address)
  is: '0x129443cA2a9Dec2020808a2868b38dDA457eaCC7'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: team
  ref: https://github.com/bcnmy/documentation/blob/0bacaf0f12ac7ee50db67b24d8dfbbfa46623134/docs/pages/smartAccountsV2/contracts.md?plain=1#L26
  says: Biconomy's own documentation lists this address as its Verifying Paymaster V1.1.0
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x00000f79b7faf42eebadba19acc07cd08af44789"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x129443ca2a9dec2020808a2868b38dda457eacc7"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x00000f79b7faf42eebadba19acc07cd08af44789"
  data: "0x6c19e783000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-00000f79, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Biconomy VerifyingSingletonPaymaster: sponsorship needs the stored signer''s ECDSA approval;
    the live owner can swap it with setSigner; dapp deposits withdraw without a signature. PQ-17 migration notice,
    INFORMATIONAL from LOW; project from Biconomy docs at a commit. Whose open; candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp compares recover with the stored signer; setSigner owner-only; Biconomy docs at a commit list the address"
  claims: "51fc64c263d44bc44c5ae672ae0a9856239e4352e373ae1b66081e6f0b18c4f0"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "da918282ed5f53c1a5920ab6d7295ada3737df2b4a9cf2cd86aef303e33e10b9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "c0223b71d7013cc0155b405ad41045d9ecb62a7f2b68512d6c28e08b372a27bc"
related: []
---

## What happens

This paymaster pays gas for user operations that one stored signer key approves with an ECDSA signature. If that key's account takes real code, sponsoring stops: the recovery runs before any code of the signer. The owner can replace the signer.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x00000f79b7faf42eebadba19acc07cd08af44789#code) compares the recovered address with the stored verifyingSigner.
- [setSigner](https://etherscan.io/address/0x00000f79b7faf42eebadba19acc07cd08af44789#code) lets the owner, an account without code, install a new signer.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (BasePaymaster.sol, 29-36) accepts calls from the EntryPoint 0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789 and runs _validatePaymasterUserOp (VerifyingSingletonPaymaster.sol, 193-240): it hashes the operation, requires a 65-byte signature, and compares verifyingSigner with ECDSA.recover of the eth-signed hash (line 211). OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol 152-154, 26-27), which is what EIP-8151 returns for a signer with real code, so validation reverts and the operation is not sponsored. verifyingSigner is 0xc6dab8652e5e9749523ba948f42d5944584e4e73 at the block, an account with no code and nonce 0. setSigner (132-140) is onlyOwner; the owner is 0x129443ca2a9dec2020808a2868b38dda457eacc7, an account with no code and nonce 421. Dapp deposits (paymasterIdBalances, 1.59 ETH at the EntryPoint) are withdrawn by each depositor with withdrawTo (110-123), a direct call with no signature, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: there is none; the only check is the ECDSA comparison at line 211.
- Ruled out: a direct call that sponsors an operation without the signer's signature: the only acceptance path is validatePaymasterUserOp, so this is a stored replaceable key, not a signed shortcut.
- Ruled out: locked funds: depositors withdraw their gas balances with withdrawTo by direct call (lines 110-123).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in OpenZeppelin ECDSA, with all gas forwarded.
- Ruled out: an implementation behind proxies: the address is a plain contract with its own state (signer and owner set) and no copies.
- Covered: the owner 0x1294…acc7 replaces the signer by setSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Who sent the 0.01 ETH this address holds directly, and can anyone take it out? No function of this contract sends its own ETH, and the deploying transaction carried none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
