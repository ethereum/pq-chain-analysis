---
id: maskhumanv2-6d77496b-rotate-signer-before-migrating
format: 2
title: MaskHuman presale stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale works until the signer's account takes real code; the owner can replace the signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  name: MaskhumanV2
  code: verified
  code_url: https://etherscan.io/address/0x6d77496b7c143d183157e8b979e47a0a0180e86b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32f4b63a46c1d12ad82cabc778d75abf9889821a'
value:
  usd: 953
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer, and withdraw the earnings, before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 2120
  has: return _signerAddress == hash.recover(signature);
  says: the signature must recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 2087
  has: require(matchAddressSigner(msg.sender, sig), "no direct mint");
  says: presaleBuy requires the signer's signature over the buyer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  lines:
  - 2106
  - 2107
  has: function setSignerAddress(address addr) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  line: 1144
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions take the owner's direct call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner
  call: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  fn: owner()(address)
  is: '0x32f4b63a46c1d12ad82cabc778d75abf9889821a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x32f4b63a46c1d12ad82cabc778d75abf9889821a'
  is: empty
  says: the owner and signer account has no code
  for:
  - what
- id: signer-slot
  storage: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  slot: '0x19'
  is: '0x00000000000000000000000032f4b63a46c1d12ad82cabc778d75abf9889821a'
  says: the stored signer is the owner's address
  for:
  - what
- id: live
  call: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  fn: presaleLive()(bool)
  is: 'true'
  says: the presale is open at the block
  for:
  - what
- id: no-1271
  bytecode: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: withdraw-transfer
  source: '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  file: MaskhumanV2.sol
  lines:
  - 2169
  - 2170
  has: payable(msg.sender).transfer(address(this).balance);
  says: the only ETH exit is an owner-only 2,300-gas transfer to the caller
  for:
  - action
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6d77496b7c143d183157e8b979e47a0a0180e86b'
  is: '528000000000000000'
  says: the contract holds 0.528 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d77496b-k, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the owner (also the signer) can take the held ETH only through withdrawEarnings, a 2,300-gas
    transfer to itself, so impact is funds-locked; whose: the 0.528 ETH is the operator''s mint earnings, so value.whose
    is operator; action: say to withdraw the earnings (or move ownership) as well as set a new signer before migrating
    (the card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MaskhumanV2 (verified): the free presale mint needs a signature by the stored signer (line 2120,
    no ERC-1271), which is the owner''s own key account; the owner can replace it with setSignerAddress. Presale
    open, 12 minted. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter''s whose and action points are taken
    (operator''s mint earnings; withdraw them first). Its impact point is not: withdrawEarnings pays the owner by
    a 2,300-gas transfer, but the owner can hand ownership to another account by a direct call with no signature,
    so AGENTS.md''s funds-locked rule (every other path needs its signature) does not apply; impact stays liveness,
    as on the WittyPixels card.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on checks that re-ran ok: presaleBuy needs a signature that recovers to the stored signer, which is the owner's address, has no code and can be replaced by the owner alone, and the presale is live. PQ-17 at INFORMATIONAL with impact liveness is right, because the 2,300-gas withdrawal is not the only exit: the owner can transfer ownership by a direct call."
  claims: "f89031f6aae535e99098724d6dcde74e1844684bc63c4bd8361f0614c0b9bfb8"
related: []
---

## What happens

This NFT's presale mint needs an ECDSA signature by a stored signer over the buyer's address. The presale is open at the block and the signer is also the owner, an account without code. If that account takes real code, presale mints fail until the owner sets a new signer.

## Evidence

- [presaleBuy](https://etherscan.io/address/0x6d77496b7c143d183157e8b979e47a0a0180e86b#code) requires the signature to recover to the stored signer; setSignerAddress, owner only, replaces it.

## Reviewer notes

### Mechanism

presaleBuy (lines 2085-2094) requires matchAddressSigner(msg.sender, sig), which hashes the buyer's address as an eth_sign message and compares hash.recover(signature) with _signerAddress (line 2120); OpenZeppelin ECDSA.recover calls ecrecover with all gas. _signerAddress (storage slot 25) holds 0x32f4...821a, the same address owner() returns; it has no code. setSignerAddress (lines 2106-2108) is onlyOwner, and the owner keeps calling it directly after moving to code. presaleLive() is true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: matchAddressSigner only compares the recovered address (line 2120).
- Ruled out: Fixed gas: the recovery is OpenZeppelin ECDSA.recover, a plain ecrecover call (line 1883).
- Ruled out: executeMetaTransaction (NativeMetaTransaction) checks the user's own signature and every relayed function stays open by a direct call: a separate signed shortcut, not this issue.
- Ruled out: withdrawEarnings sends the ETH with a 2,300-gas transfer to the owner; the owner can still transferOwnership by a direct call, so nothing is locked by the signer moving.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
