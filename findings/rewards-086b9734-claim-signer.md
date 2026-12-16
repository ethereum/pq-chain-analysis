---
id: rewards-086b9734-claim-signer
format: 2
title: Rewards distributor pays any signed WETH claim on one forgeable ECDSA key
status: confirmed
severity: HIGH
justification: One ECDSA key signs every claim; the code cannot change and has no withdrawal, so the pool stays exposed.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  name: "Rewards"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x086b9734d33783bbe4fbc8249df4c686aae27054#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x90b6c61b102ea260131ab48377e143d6eb3a9d4b"
value:
  usd: 34172
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have claimants claim, then point the signer at an address with no known key so no forged claim can pass.
evidence_level: source
checks:
- id: recover
  source: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  file: contracts/rewards/Rewards.sol
  line: 97
  has: "address signatureSigner = _hash(recipient).recover(v, r, s);"
  says: the claim digest is recovered with OpenZeppelin ECDSA
  for: [what, evidence-1, justification]
- id: compare
  source: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  file: contracts/rewards/Rewards.sol
  line: 98
  has: "require(signatureSigner == rewardsSigner, \"Invalid Signature\");"
  says: the recovered address must equal the stored signer
  for: [what, evidence-1, justification]
- id: wallet
  source: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  file: contracts/rewards/Rewards.sol
  line: 100
  has: "require(recipient.wallet == msg.sender, \"Sender wallet Mismatch\");"
  says: the caller must be the signed wallet, which the signer chooses
  for: [what, notes]
- id: pay
  source: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  file: contracts/rewards/Rewards.sol
  line: 109
  has: "tokeToken.safeTransfer(recipient.wallet, claimableAmount);"
  says: the signed amount, less what that wallet already claimed, is paid to it
  for: [what, evidence-1, whose]
- id: setsigner
  source: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  file: contracts/rewards/Rewards.sol
  line: 80
  has: "function setSigner(address newSigner) external override onlyOwner {"
  says: only the owner can replace the signer, and only with another address checked by ECDSA
  for: [evidence-3, justification, action]
- id: no-withdraw
  selector: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: withdraw(address,uint256)
  absent: true
  says: the code has no withdraw(address,uint256)
  for: [whose, justification, evidence-3]
- id: no-withdraw1
  selector: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: withdraw(uint256)
  absent: true
  says: the code has no withdraw(uint256)
  for: [whose, justification]
- id: no1271
  bytecode: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for: [justification, notes]
- id: signer
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: rewardsSigner()(address)
  is: "0xba0846ece7f77f969393fbc914d216db30f5586e"
  says: the signer is 0xba0846ec
  for: [notes]
- id: token
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: tokeToken()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: the paid token is WETH
  for: [what]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x086b9734d33783bbe4fbc8249df4c686aae27054"]
  is: "24304788546638969624"
  says: the distributor holds 24.30 WETH
  for: [what, evidence-2]
- id: forged
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  data: "0xe1fc869100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000001514bf4692f65fb18000000000000000000000000000000000000000000000000000000000000001b45153ff334e6d084d738c9160e8d1600b22010906f523422ce1b30401f5f0c1f681322167d5fef6120b8eae0dda873a665d2a75b774025f75d366686ed6f8dfa"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x086b9734d33783bbe4fbc8249df4c686aae27054":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key stored as signer, its signed claim of all the WETH to a new wallet succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  data: "0xe1fc869100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000001514bf4692f65fb18000000000000000000000000000000000000000000000000000000000000001b45153ff334e6d084d738c9160e8d1600b22010906f523422ce1b30401f5f0c1f681322167d5fef6120b8eae0dda873a665d2a75b774025f75d366686ed6f8dfa"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Invalid Signature
  says: the same claim without that key as signer is refused
  for: [evidence-2]
- id: owner
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: owner()(address)
  is: "0x90b6c61b102ea260131ab48377e143d6eb3a9d4b"
  says: the owner is the Safe 0x90b6c61b
  for: [evidence-3]
- id: safe-threshold
  call: "0x90b6c61b102ea260131ab48377e143d6eb3a9d4b"
  fn: getThreshold()(uint256)
  is: "5"
  says: the owner Safe needs 5 signatures
  for: [evidence-3]
- id: setsigner-owner
  call: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x90b6c61b102ea260131ab48377e143d6eb3a9d4b"
  is: "0x"
  says: the owner Safe can replace the signer at the block
  for: [action, evidence-3]
- id: no-impl-slot
  storage: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for: [justification, whose]
- id: no-upgrade
  selector: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for: [justification, whose]
- id: no-upgrade-call
  selector: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for: [justification, whose]
- id: no-recover
  selector: "0x086b9734d33783bbe4fbc8249df4c686aae27054"
  fn: recoverERC20(address,uint256)
  absent: true
  says: the code has no recoverERC20 rescue
  for: [justification, whose]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA against rewardsSigner; forged-key claim of all WETH succeeds; no upgrade slot or selector and no withdraw, so only claimants claiming protects it"
  claims: "0e597d7efcf93d25c439931fc7104892422a19988ae673c72795a4f33c4d7f2f"
related:
- rewards-086b9734-rotate-signer-before-migrating
---

## What happens

This Rewards contract pays WETH to the wallet a claim names, in the amount it names, when its one stored signer key signs it, checked with ECDSA. It holds 24.30 WETH; its owner cannot upgrade it or withdraw. A quantum attacker who recovers that key can sign a claim of all of it for a fresh wallet.

## Evidence

- The [verified source](https://etherscan.io/address/0x086b9734d33783bbe4fbc8249df4c686aae27054#code) recovers the claim with ECDSA, requires the stored signer, then pays the signed amount to the signed wallet.
- On [this contract](https://etherscan.io/address/0x086b9734d33783bbe4fbc8249df4c686aae27054), with a test key stored as signer, a claim of all 24.30 WETH from a new wallet succeeds; without it, it reverts.
- The owner, a 5-of-11 [Safe](https://etherscan.io/address/0x90b6c61b102ea260131ab48377e143d6eb3a9d4b), can only replace the signer with another address; the code has no withdrawal.

## Reviewer notes

### Mechanism

claim(recipient, v, r, s) (lines 91-112) hashes Recipient(chainId, cycle, wallet, amount) under the domain "TOKE Distribution" version 1, recovers it with OpenZeppelin ECDSA (97) and requires rewardsSigner (98). The caller must be recipient.wallet (100), which the signer picks; the wallet is paid amount minus claimedAmounts[wallet] (102-109). The amount is cumulative and bounded only by the balance, so a fresh wallet takes everything. The whole verified source has two owner functions, setSigner (80) and Ownable's: no withdrawal, no upgrade. setSigner stores another address, still checked with ECDSA.

### Checks

- Block 26,638,000: rewardsSigner 0xba0846ec; owner() the Safe 0x90b6c61b (VERSION 1.1.1, threshold 5, 11 owners); tokeToken() is WETH and the balance 24.30 WETH; slot 2 holds the signer.
- A claim built with private key 1 (address 0x7e5f4552) for 24,304,788,546,638,969,624 wei to 0x…beef, cycle 1, sent from 0x…beef, succeeds with slot 2 overridden to that address, and reverts "Invalid Signature" without it.
- setSigner(0x…dEaD) from the Safe succeeds as a call.
- whose users: the balance is owed to reward claimants and the owner cannot take it out.
- Ruled out: an upgrade (EIP-1967 slot empty, no upgradeTo or upgradeToAndCall) and a rescue or withdraw selector. Team: no verified line or call names one, so project stays empty.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: confirmed by casparschwa's agent (#2999). HIGH stands: the Safe can only replace the signer, and a dead signer locks the WETH, so only claimants claiming protects it (many independent parties).
