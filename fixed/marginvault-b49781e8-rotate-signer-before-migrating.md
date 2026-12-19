---
id: marginvault-b49781e8-rotate-signer-before-migrating
format: 2
title: Vault's Permit2 transfers stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  name: MarginVault
  code: verified
  code_url: https://etherscan.io/address/0xb49781e8c39c75f413c1178f395bf68b0bee8d00#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6161b0da58d4a6980c974ff3e679e292f6da15b0'
value:
  usd: 553
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Transfer ownership to a key that will keep signing before moving the owner's account to real code.
evidence_level: source
checks:
- id: callback
  source: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  file: src/Vault.sol
  lines:
  - 48
  - 49
  has: function isValidSignature(bytes32 _hash, bytes calldata _signature)
  says: the vault answers ERC-1271 signature checks for Permit2
  for:
  - what
- id: ecdsa
  source: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  file: src/Vault.sol
  line: 50
  has: 'return ECDSA.recover(_hash, _signature) == owner() ? MAGICVALUE : bytes4(0xffffffff);'
  says: a signature counts only if ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  file: src/Vault.sol
  line: 88
  has: IERC20(_token).forceApprove(permit2, type(uint256).max);
  says: each added asset is approved to Permit2 without limit
  for:
  - what
- id: withdraw
  source: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  file: src/Vault.sol
  lines:
  - 37
  - 44
  has: IERC20(_token).safeTransfer(msg.sender, quantity);
  says: a depositor withdraws by a direct call with no signature
  for:
  - what
- id: transfer
  source: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another address by a direct call
  for:
  - action
  - evidence-3
  - justification
- id: permit2
  call: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  fn: permit2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the vault's Permit2 is the canonical Permit2
  for:
  - what
- id: allowance
  call: '0x00000000efe302beaa2b3e6e1b18d08d69a9012a'
  fn: allowance(address,address)(uint256)
  args:
  - '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 may move any amount of AUSD out of the vault
  for:
  - what
- id: owner
  call: '0xb49781e8c39c75f413c1178f395bf68b0bee8d00'
  fn: owner()(address)
  is: '0x6161b0da58d4a6980c974ff3e679e292f6da15b0'
  says: the owner whose ECDSA key the vault trusts
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
- id: ownercode
  code: '0x6161b0da58d4a6980c974ff3e679e292f6da15b0'
  is: empty
  says: the owner is an account without code at the block
  for:
  - evidence-1
- id: usedtx
  tx: '0xd5321ced20a662fb203cf7f28217b3a735c0642d6bbaf002f3b7d48919723d7c'
  to: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  ok: true
  says: a call to Permit2 that succeeded
  for:
  - evidence-2
- id: ausdlog
  logs: '0x00000000efe302beaa2b3e6e1b18d08d69a9012a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000b49781e8c39c75f413c1178f395bf68b0bee8d00'
  - '0x0000000000000000000000006161b0da58d4a6980c974ff3e679e292f6da15b0'
  from: 25596782
  to: 25596782
  count: 1
  has: 000000000000000000000000000000000000000000000000000000012a05f200
  says: in that block AUSD moved 5,000,000,000 units from the vault to the owner
  for:
  - evidence-2
- id: decimals
  call: '0x00000000efe302beaa2b3e6e1b18d08d69a9012a'
  fn: decimals()(uint8)
  is: 6
  says: AUSD has 6 decimals, so 5,000,000,000 units are 5,000 AUSD
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b49781e8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MarginVault: Permit2 moves the vault''s tokens only on a signature that isValidSignature recovers
    (ECDSA) to the stored owner, an EOA; transferOwnership hands the key on first. A migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. whose stays empty: the USDC counted could not be tied to depositors. The
    refuter agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (src/Vault.sol:50) accepts only ECDSA.recover == owner(); no owner function moves vault tokens directly; cited tx is Permit2 permitWitnessTransferFrom; transferOwnership rotates."
  claims: "7080be82043d9536cbf2c828f63ba202f3eca29f76f22fd748205a315b0dde6e"
related: []
---

## What happens

The vault lets Permit2 move its tokens, approved without limit, when its owner signs with ECDSA. If the owner's account takes real code, these transfers fail; an EIP-7702 delegation keeps working, and depositors still withdraw directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb49781e8c39c75f413c1178f395bf68b0bee8d00#code) accepts a signature only when ECDSA recovers the owner, an account without code.
- [A Permit2 transfer](https://etherscan.io/tx/0xd5321ced20a662fb203cf7f28217b3a735c0642d6bbaf002f3b7d48919723d7c) moved 5,000 AUSD from the vault to the owner.
- The [owner](https://etherscan.io/address/0x6161b0da58d4a6980c974ff3e679e292f6da15b0) can hand ownership to a new key with transferOwnership.

## Reviewer notes

### Mechanism

addAsset (Vault.sol line 88) approves Permit2 (immutable permit2) for the full amount of each asset. Permit2 sees the vault has code and asks isValidSignature (lines 49-51), which recovers the hash with OpenZeppelin ECDSA.recover and returns the ERC-1271 magic value only if the recovered address equals owner(). Under EIP-8151 an owner with real code recovers nothing; ECDSA.recover reverts on the zero address, so every Permit2 transfer out of the vault reverts. The owner is a stored Ownable value; transferOwnership (Ownable.sol line 84) replaces it by a direct call, which an owner with code can still make. addAsset and setRate are direct onlyOwner calls and are not affected. Depositors' deposit and withdraw are direct calls with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct owner path that moves the vault's tokens without a signature: none; the only owner functions are addAsset, setRate and Ownable's (Vault.sol lines 83-98).
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature recovers with ECDSA only (line 50).
- Ruled out: breaks by itself: ECDSA.recover forwards all gas to the precompile; the dossier lists no replay and no fixed gas.
- Ruled out: whose: AUSD held is depositors' (the owner holds no AUSD shares at the block), but the priced USDC's share holder was not established, so whose stays empty.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
