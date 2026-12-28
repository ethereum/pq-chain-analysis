---
id: uninterestedunicornsgenesisvx-cf87bb72-signer-upgrade-only
format: 2
title: UU Genesis VX free mints stop if its claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  name: UninterestedUnicornsGenesisVX
  code: verified
  code_url: https://etherscan.io/address/0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168#code
  proxy_of: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade to code that can replace the claim and mint signers, and replace them, before either key's account
  takes real code.
evidence_level: source
checks:
- id: recclaim
  source: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  file: contracts/UninterestedUnicornsGenesisVX.sol
  line: 407
  has: return CLAIM_SIGNER == hash.recover(signature);
  says: the free mint's signature is recovered with ECDSA and compared with the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: recmint
  source: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  file: contracts/UninterestedUnicornsGenesisVX.sol
  line: 388
  has: return MINT_SIGNER == hash.recover(signature);
  says: the paid mint's signature is compared with the stored mint signer
  for:
  - evidence-2
- id: claimreq
  source: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  file: contracts/UninterestedUnicornsGenesisVX.sol
  line: 149
  has: '"UUv3: Claim Invalid Signature"'
  says: createVoxelFree reverts unless claimSigned holds
  for:
  - what
- id: initwrite
  source: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  file: contracts/UninterestedUnicornsGenesisVX.sol
  lines:
  - 116
  - 117
  has: CLAIM_SIGNER = __claimSigner; MINT_SIGNER = __mintSigner;
  says: the initializer writes both signer keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initializer
  source: '0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168'
  file: contracts/UninterestedUnicornsGenesisVX.sol
  line: 98
  has: ) public initializer {
  says: the initializer can run once
  for:
  - evidence-1
  - what
- id: initslot
  storage: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized
  for:
  - evidence-1
- id: claimslot
  storage: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  slot: '0x168'
  is: '0x000000000000000000000000fb9d74a09fa42108d0f976910fde68e1e4624ad6'
  says: the claim signer stored at the proxy is 0xfb9d...4ad6
  for:
  - what
- id: mintslot
  storage: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  slot: '0x169'
  is: '0x0000000000000000000000002dffcbac3472f614258d90fdcab1b225ed3f1e32'
  says: the mint signer stored at the proxy is 0x2dff...1e32
  for:
  - evidence-2
- id: claimcode
  code: '0xfb9d74a09fa42108d0f976910fde68e1e4624ad6'
  is: empty
  says: the claim signer has no code at the block
  for:
  - notes
- id: open
  call: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  fn: isVoxelMintingOpen()(bool)
  is: true
  says: the free mint is open at the block
  for:
  - what
- id: ucdclosed
  call: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  fn: isVoxelMintingUcdOpen()(bool)
  is: false
  says: the paid mint is closed at the block
  for:
  - evidence-2
- id: supply
  call: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  fn: totalSupply()(uint256)
  is: 1517
  says: 1,517 tokens have been minted through this proxy
  for:
  - what
- id: upgrade
  source: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  file: solc_0.8/proxy/OptimizedTransparentUpgradeableProxy.sol
  lines:
  - 95
  - 96
  has: function upgradeTo(address newImplementation) external ifAdmin { _upgradeToAndCall(newImplementation, bytes(""),
    false);
  says: the proxy's admin can replace its implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminslot
  storage: '0xcf87bb72b79f29cf11aba575058930811b42a8c1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001dac4a46d30ccbf78a168812ae9a824f4de82d53'
  says: the proxy's admin is the contract 0x1dac...2d53
  for:
  - action
  - evidence-2
  - justification
- id: adminupgrade
  selector: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
  fn: upgrade(address,address)
  says: the admin contract has an upgrade function
  for:
  - action
- id: adminowner
  call: '0x1dac4a46d30ccbf78a168812ae9a824f4de82d53'
  fn: owner()(address)
  is: '0x9f621276d7f8ca616d76de692464aef6159c3eb4'
  says: the admin contract is owned by 0x9f62...3eb4
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x9f621276d7f8ca616d76de692464aef6159c3eb4'
  is: empty
  says: the admin contract's owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x9f621276d7f8ca616d76de692464aef6159c3eb4'
  is: 178
  says: that owner account has sent 178 transactions
  for:
  - notes
- id: "who-sends"
  source: "0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168"
  file: "contracts/UninterestedUnicornsGenesisVX.sol"
  line: 165
  has: "_safeMint(msg.sender, _tokenIds.current());"
  says: "createVoxelFree acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cf87bb72, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Uninterested Unicorns Genesis proxy: the open free mint checks a claim signer with plain ecrecover,
    and only the initializer writes that key, so replacing it takes a proxy upgrade by the ProxyAdmin''s owner.
    Moved to signer-upgrade-only, INFORMATIONAL. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The open free mint recovers with ECDSA against a claim key written only at initialization; the slots, the open flag and the ProxyAdmin owner's upgrade right are read on chain. INFORMATIONAL under signer-upgrade-only fits."
  claims: "feff6c70ab7112d49c48e9eb0896bffca6524ba9fbfab2eac9c5f0c71656b45d"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed free mint only; claim and mint signers written once in initialize, replaced only by a ProxyAdmin upgrade; paid mint is shut; no funds behind it; 19 checks ok."
  claims: "c7acf0a8a06d0d45c285405efe5a601ac12d137769e102211350e1cd91e09c0a"
related: []
---

## What happens

This proxy runs the UU Genesis VX NFT; its free mint is open and needs a signature from a stored claim key. If that key's account takes real code, free mints fail until an upgrade replaces the key. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claimSigned](https://etherscan.io/address/0x7b8dfcc6506055ec8caeeea8b78f8a94492e9168#code) recovers the signer with ECDSA and compares it with a claim key that only initialization writes.
- [The proxy](https://etherscan.io/address/0xcf87bb72b79f29cf11aba575058930811b42a8c1#code) lets its admin contract, owned by one account, upgrade the code; the paid mint, checked against a second key, is closed.

## Reviewer notes

### Mechanism

createVoxelFree (lines 131-173 of the implementation) requires voxelMintingOpen, then claimSigned (lines 398-408), which recovers keccak256(sender, parent ids) with OpenZeppelin ECDSA and compares the result with CLAIM_SIGNER (storage slot 360 of the proxy, 0xfb9d...4ad6, no code, nonce 0). createVoxelUCD does the same with mintSigned and MINT_SIGNER (slot 361, 0x2dff...1e32, no code, nonce 0), but voxelMintingUcdOpen is false at the block; the DEFAULT_ADMIN_ROLE holder can toggle it back on. Both keys are written only in the initializer (lines 116-117), which has run (slot 0 is 1). No function replaces them, so a new key needs an upgrade: the proxy's immutable admin is a ProxyAdmin contract 0x1dac...2d53 with upgrade(address,address), owned by the account 0x9f62...3eb4 (no code), which also owns the token and is the only DEFAULT_ADMIN_ROLE member. Under EIP-8151 a signer whose account takes real code recovers to nothing, the comparison fails and every signed mint reverts. The admin's airdrop (lines 295-298) still mints without a signature. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for CLAIM_SIGNER or MINT_SIGNER: the only writes are lines 116-117 of the initializer, so this is not a stored key a function can rotate (the row's old issue).
- Ruled out: an ERC-1271 path for a signer with code: claimSigned and mintSigned only compare the ECDSA result (lines 388, 407).
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA, which calls ecrecover with all gas.
- Ruled out: an unused address: the proxy is initialized and has minted 1,517 tokens, and the free mint is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
