---
id: zneakerheadz-7b0238e3-rotate-signer-before-migrating
format: 2
title: ZneakerHeadz whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account moves to real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  name: ZneakerHeadz
  code: verified
  code_url: https://etherscan.io/address/0x7b0238e3710daeb66cd245d1fa284f061bf1b5be#code
  copies: 1
  admin: '0x5ddde309b99eaec46ddb97f49443e74a240990e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the signing key with setSigningAddress before the key's account moves to real code.
evidence_level: source
checks:
- id: wlmint
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/zneakerheadz.sol
  line: 82
  has: function whitelistMint(uint256 _count, uint256 _discount, bytes calldata _signature) external payable requiresDiscount(_signature,
    _discount) requireActiveWhitelist noContracts {
  says: whitelistMint is guarded by the signed discount, the whitelist flag and the tx.origin gate
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/mason/utils/EIP712Common.sol
  line: 116
  has: address recoveredAddress = digest.recover(signature);
  says: requiresDiscount recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/mason/utils/EIP712Common.sol
  line: 117
  has: if(recoveredAddress != signingKey) revert InvalidSignature();
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 79
  - 81
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner replaces the signing key with setSigningAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flip
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/mason/utils/Toggleable.sol
  lines:
  - 15
  - 17
  has: function flipWhitelistState() external onlyOwner {
  says: the owner switches whitelist minting on or off
  for:
  - evidence-2
- id: capline
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/zneakerheadz.sol
  line: 83
  has: if(_totalMinted() + _count > MAX_SUPPLY) revert ExceedsMaxSupply();
  says: whitelistMint stops once the minted total reaches MAX_SUPPLY
  for:
  - what
- id: start
  source: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  file: contracts/zneakerheadz.sol
  lines:
  - 161
  - 162
  has: return 1;
  says: token ids start at 1, so minted is the next id minus 1
  for:
  - what
- id: owner
  call: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  fn: owner()(address)
  is: '0x5ddde309b99eaec46ddb97f49443e74a240990e8'
  says: the owner who can replace the signing key and switch the whitelist
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x5ddde309b99eaec46ddb97f49443e74a240990e8'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
- id: key
  storage: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  slot: 9
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored signing key in slot 9 is set to an address
  for:
  - what
- id: keycode
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - justification
- id: wlflag
  call: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  fn: whitelistIsActive()(bool)
  is: true
  says: whitelist minting is on at the block
  for:
  - what
- id: maxsupply
  call: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  fn: MAX_SUPPLY()(uint256)
  is: 5555
  says: the cap on minted tokens is 5,555, with no setter
  for:
  - what
- id: minted
  storage: '0x7b0238e3710daeb66cd245d1fa284f061bf1b5be'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000439'
  says: the next token id is 1,081, so 1,080 tokens are minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b0238e3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZneakerHeadz: whitelist mints need an ECDSA signature from the stored signing key, which the
    owner replaces with setSigningAddress; whitelist minting is on and 1,080 of 5,555 are minted at the block. Re-rated
    from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint compares ECDSA with the stored key (wlmint, recover, compare); owner-only setter (setter); whitelist on, 1,080 minted under the cap (wlflag, minted, maxsupply)"
  claims: "af19dbd373c568338839785472c8b7197d6e7c73b6370658c7b251eed1bf935f"
related: []
---

## What happens

ZneakerHeadz's discounted whitelist mint needs an ECDSA signature from one stored signing key. Whitelist minting is on at the block, and 1,080 of 5,555 tokens are minted. If the key's account moves to real code, those mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x7b0238e3710daeb66cd245d1fa284f061bf1b5be#code) recovers the signature with ECDSA and reverts unless it matches the stored signing key.
- The [owner](https://etherscan.io/address/0x5ddde309b99eaec46ddb97f49443e74a240990e8), an account without code, can replace the key with setSigningAddress and switch whitelist minting.

## Reviewer notes

### Mechanism

whitelistMint (zneakerheadz.sol line 82) runs requiresDiscount (EIP712Common.sol lines 102-119): it reverts when signingKey is zero, builds an EIP-712 digest of the caller and the discount, recovers it with OpenZeppelin ECDSA.recover (ecrecover only, no ERC-1271) and reverts unless the result equals the stored signingKey. Then requireActiveWhitelist (Toggleable.sol lines 28-31) needs whitelistIsActive, noContracts needs msg.sender == tx.origin, and line 83 caps the total minted at MAX_SUPPLY, which has no setter. MAX_PER_WALLET plus the discount limits each wallet; the owner can raise MAX_PER_WALLET. setSigningAddress (EIP712Common.sol line 79, onlyOwner) replaces the key; flipWhitelistState (Toggleable.sol line 15, onlyOwner) switches the sale. At the block: signingKey (slot 9) is 0xd05f9d82c76076d0af50d14ad7273984d25fa9e4, an account without code; whitelistIsActive is true; _currentIndex (slot 0) is 1,081 with _startTokenId 1, so 1,080 of MAX_SUPPLY 5,555 are minted; the owner 0x5ddde309b99eaec46ddb97f49443e74a240990e8 has no code. The path is live. The contract is not a proxy and forwards each mint payment to its PaymentSplitter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: requiresDiscount, requiresClaim and requiresWhitelist call only ECDSA.recover (EIP712Common.sol lines 97, 116, 132).
- Ruled out: a closed path: MAX_SUPPLY has no setter, but 4,475 tokens remain under it, the key is set and the whitelist is on, so the signed mint is open.
- Ruled out: another way to the same act: ownerMint (zneakerheadz.sol line 76) lets the owner mint to any recipient without a signature, so the owner can serve listed buyers by hand; buyers themselves have no unsigned discounted path.
- Ruled out: the msg.sender == tx.origin gate on whitelistMint concerns buyers, not the signing key, and is not filed on its own.
- Ruled out: a fixed gas amount for the recovery: the code calls ecrecover through Solidity with all gas, and the scan found no constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
