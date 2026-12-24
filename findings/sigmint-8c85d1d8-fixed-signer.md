---
id: sigmint-8c85d1d8-fixed-signer
format: 2
title: Signed mints of this NFT stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  name: SigMint
  label: 'deployed by D3conomist: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code while signed mints are wanted, or deploy a new contract
  with a new signer.
evidence_level: source
checks:
- id: compare
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1459
  has: if (_signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature)) {
  says: mint compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pass
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1464
  has: require(_pass, "Invalid hash/signature pair or signature timed out");
  says: mint reverts unless the signer matched
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1425
  has: address private immutable signer;
  says: 'the signer is immutable: no function can change it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1436
  has: signer = _signer;
  says: the signer is set once, in the constructor
  for:
  - action
  - evidence-1
  - justification
- id: team
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1435
  has: ERC721("D3CONOMIST", "D3C")
  says: the verified source names the collection D3CONOMIST
  for:
  - notes
- id: recover-zero
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  lines:
  - 1347
  - 1349
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns nothing is an invalid signature, which recover turns into a revert
  for:
  - what
- id: pushsigner
  bytecode: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  has: 7f0000000000000000000000007942b5f952282410d56085e46262e12176600e019050600033600c
  says: mint loads the immutable signer as the constant 0x7942b5f9...0e01
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x7942b5f952282410d56085e46262e12176600e01'
  is: empty
  says: the signer key has no code at the block
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x7942b5f952282410d56085e46262e12176600e01'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - what
- id: paused
  call: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  fn: paused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - evidence-2
  - what
- id: setpaused
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  lines:
  - 1481
  - 1482
  has: function setPaused(bool _state) public onlyOwner {
  says: the owner can unpause the sale
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  fn: owner()(address)
  is: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key account with an EIP-7702 delegation, so it can still call setPaused
  for:
  - what
- id: owner-nonce
  nonce: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
  is: 416
  says: the owner has sent 416 transactions
  for:
  - what
- id: withdraw
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: SigMint.sol
  line: 1486
  has: '(bool os, ) = payable(owner()).call{value: address(this).balance}("");'
  says: mint payments go to the owner on withdraw
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: who-sends
  source: '0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f'
  file: 'SigMint.sol'
  line: 1458
  has: 'if (_hash == keccak256(abi.encode(msg.sender, mintTable[msg.sender], address(this)))) {'
  says: 'the signed data names the caller, so the user sends the call'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8c85d1d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SigMint (verified): mint passes only when the recovered address (all gas) equals a signer fixed
    at deployment 0x7942...0e01 (no code, nonce 0), no setter, no ERC-1271; paused, but the live owner can unpause
    and 394 of 2,500 are minted. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Reader''s correction
    before refutation: dropped project d3conomist, which cited only the collection''s name (#797). Refuter agreed.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SigMint (verified): mint passes only when the recovered address (all gas) equals a signer fixed at deployment 0x7942...0e01 (no code, nonce 0), no setter, no ERC-1271; paused, but the live owner ca..."
  claims: "b4dae64448f70c9cafa207e890272b111062171d947ae46dc106345da4060ce2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2f020c9eb5fe7dc6ba672274f1eb028122f80bb0f3e509d40b88ddee8f682349"
related: []
---

## What happens

This NFT sale mints to a buyer only with a voucher signed by one key fixed at deployment, a plain account that has never sent a transaction. If that account takes real code, every signed mint reverts. The sale is paused; the owner, a live account, can reopen it. Minters can't make the key vouch.

## Evidence

- [mint](https://etherscan.io/address/0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f#code) recovers the voucher's signer and reverts unless it equals the signer set in the constructor.
- [setPaused](https://etherscan.io/address/0x8c85d1d842f32247834c550ec1ad10e9c3a64c2f#code) lets the owner reopen the sale, which is paused.

## Reviewer notes

### Mechanism

mint (lines 1451-1467) requires the sale unpaused (line 1452), then requires _hash to be keccak256(msg.sender, mintTable[msg.sender], this) and the address recovered from the eth-signed hash to equal the immutable signer (lines 1458-1459); otherwise it reverts (line 1464). signer is immutable (line 1425), set once in the constructor (line 1436); the runtime code pushes it as the constant 0x7942b5f9...0e01 in mint. ECDSA.recover reverts when ecrecover returns zero (lines 1347-1349), so under EIP-8151 a signer with real code makes every signed mint revert; an EIP-7702 delegation still recovers. At the block the sale is paused, 394 tokens of 2,500 are minted, the contract holds no ETH, and the signer key has no code and nonce 0. The owner 0xdf46...b0ce is an EOA with an EIP-7702 delegation and nonce 416; setPaused (lines 1481-1483) can reopen the sale. teamMint (lines 1507-1509) lets the owner mint to itself without a signature, but buyers have no unsigned path. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint has none (lines 1451-1467).
- Ruled out: a way to replace the signer: it is immutable (line 1425) and no setter writes it; only the constructor sets it (line 1436).
- Ruled out: a fixed gas amount: the recovery is a static call to the precompile with all remaining gas (GAS STATICCALL in the runtime code), so there is no fixed-gas-recovery issue on this path, and the dossier lists no such row for this address.
- Ruled out: a rated re-check of others' reliance: a voucher is used by the buyer at mint time, and the signer key has never acted on chain; nothing a third party already acted on is checked later.
- Ruled out: a direct path for buyers: teamMint (lines 1507-1509) mints only to the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
