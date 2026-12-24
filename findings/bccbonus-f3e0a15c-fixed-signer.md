---
id: bccbonus-f3e0a15c-fixed-signer
format: 2
title: Bonus claims stop for good if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  name: BCCBonus
  code: verified
  code_url: https://etherscan.io/address/0xf3e0a15c08a482bfbc71336644244f829ebb5e89#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa78ada29f1c8cbecdb3faf5f00cea5b661ab7013'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims remain; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  file: BCCBonus.sol
  line: 35
  has: toEthSignedMessageHash().recover(signature.v, signature.r, signature.s) == signer
  says: claim recovers the signature with ECDSA and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-decl
  source: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  file: BCCBonus.sol
  line: 19
  has: address signer = 0xDdd5C9e35ed4AC246c7Deac4133FC0C5813b3dd2;
  says: the signer is set once, at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fns
  source: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  file: BCCBonus.sol
  lines:
  - 40
  - 56
  has: function sendData(address to, bytes calldata cd) external onlyOwner
  says: the contract's functions are claim, withdrawReward, flipClaim and sendData; none writes signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  file: BCCBonus.sol
  line: 41
  has: BCC.transfer(msg.sender, amount);
  says: a valid claim transfers BCC to the caller
  for:
  - what
- id: withdraw
  source: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  file: BCCBonus.sol
  lines:
  - 44
  - 45
  has: BCC.transfer(owner(), amount);
  says: the owner can withdraw BCC without a signature
  for:
  - what
- id: signer-slot
  storage: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  slot: '0x1'
  is: '0x000000000000000000000000ddd5c9e35ed4ac246c7deac4133fc0c5813b3dd2'
  says: the stored signer at the block is still the deployment value
  for:
  - what
- id: signer-code
  code: '0xddd5c9e35ed4ac246c7deac4133fc0c5813b3dd2'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: active
  call: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  fn: isClaimActive()(bool)
  is: true
  says: claims are switched on at the block
  for:
  - evidence-2
  - what
- id: bal
  call: '0xe1f59c2b1e0fe659830fe312e59d5e1e4f734deb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  is: '917792103459568042913079'
  says: the contract holds about 917,792 BCC (18 decimals)
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf3e0a15c08a482bfbc71336644244f829ebb5e89'
  fn: owner()(address)
  is: '0xa78ada29f1c8cbecdb3faf5f00cea5b661ab7013'
  says: the owner is set
  for:
  - what
- id: owner-nonce
  nonce: '0xa78ada29f1c8cbecdb3faf5f00cea5b661ab7013'
  min: 187
  says: the owner is an account that has sent transactions
  for:
  - what
- id: owner-code
  code: '0xa78ada29f1c8cbecdb3faf5f00cea5b661ab7013'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: "who-sends"
  source: "0xf3e0a15c08a482bfbc71336644244f829ebb5e89"
  file: "BCCBonus.sol"
  line: 41
  has: "BCC.transfer(msg.sender, amount);"
  says: "claim acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3e0a15c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BCCBonus pays BCC to a claim signed with ECDSA by one signer set at deployment; no function writes
    it and there is no ERC-1271 path, so the row moves from a replaceable key to a fixed signer: a migration notice,
    INFORMATIONAL. Claims are open and it holds about 917,792 BCC (unpriced), which the owner can withdraw or stop
    at any time, so the signer side can take back what a claimant relies on without migrating. The refuter agreed;
    no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (BCCBonus.sol:35) requires ECDSA recover == signer, set at line 19 and written by no function (lines 40-56); slot 1 still holds it, isClaimActive true, 917,792 BCC held"
  claims: "58f0801c164d77fbf88f7a528c9675d129502797e9170ff37d8b8f7405d4454c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "674b715ee7fe8722e07bc8755b832101f4e304a9c5ddde5e408dc819df27229c"
related: []
---

## What happens

It pays BCC to a caller holding a claim signed with ECDSA by one signer address set at deployment. No function replaces that signer, so claims stop if its account takes real code. Claimants cannot make it vouch. Claims are open; it holds about 917,792 BCC, which its owner can withdraw.

## Evidence

- [claim](https://etherscan.io/address/0xf3e0a15c08a482bfbc71336644244f829ebb5e89#code) pays only when the ECDSA-recovered address equals the signer set in the code, which no function changes.
- [BCC held](https://etherscan.io/token/0xe1f59c2b1e0fe659830fe312e59d5e1e4f734deb?a=0xf3e0a15c08a482bfbc71336644244f829ebb5e89): about 917,792 BCC, with claims switched on.

## Reviewer notes

### Mechanism

claim (BCCBonus.sol line 40) runs the useSignature modifier (lines 33-38): it rejects a used key, recovers keccak256(msg.sender, amount, key) as an eth-signed message with OpenZeppelin ECDSA.recover(v, r, s) (plain ecrecover, ECDSA.sol line 169, no ERC-1271 branch) and requires the result to equal the storage variable signer, initialised at line 19 to 0xddd5c9e3... and read at slot 1. claim then transfers amount BCC to the caller (line 41). The contract's only functions besides claim are withdrawReward, flipClaim and sendData (owner-only, lines 44-56) and Ownable's renounceOwnership/transferOwnership; none writes signer, and sendData makes a plain call (not a delegatecall), so the signer can never change. The owner can pause claims and withdraw the BCC. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old claim that the signer is the owner and can be rotated: the signer (slot 1, 0xddd5c9e3...) differs from the owner (0xa78ada29...), and no function writes it, so the root issue is a fixed signer, not a rotatable one.
- Ruled out: an ERC-1271 path: ECDSA.recover(v, r, s) calls ecrecover only (ECDSA.sol lines 146-189).
- Ruled out: a rated voucher finding: each claim is checked in the same call that pays it, and the owner can already pause claims (flipClaim) and withdraw the BCC (withdrawReward) without any migration, so claimers hold nothing migrating takes away.
- Ruled out: a path closed for good: claims are active at the block, the contract holds BCC, and the signer account has no code (nonce 0, a signing key presumed live).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
