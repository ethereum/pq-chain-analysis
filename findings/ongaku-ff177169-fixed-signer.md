---
id: ongaku-ff177169-fixed-signer
format: 2
title: Ongaku whitelist mint stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  name: Ongaku
  code: verified
  code_url: https://etherscan.io/address/0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4cf06ee9e632403f845aa2ceef3112d2b6f45f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signing key off real code while a whitelist sale may run; this contract cannot replace
  it.
evidence_level: source
checks:
- id: wl
  source: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  file: Ongaku.sol
  line: 2011
  has: if(signerAddressWL != keccak256(
  says: WLMint compares the recovered address with the stored signerAddressWL
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wl-recover
  source: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  file: Ongaku.sol
  line: 2016
  has: ).recover(signature)) revert("You are not in WL whitelist");
  says: the signature is recovered with ECDSA and the mint reverts if it does not match
  for:
  - evidence-1
- id: set
  source: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  file: Ongaku.sol
  line: 1983
  has: signerAddressWL = _signerAddressWL;
  says: the signer key is written in the constructor
  for:
  - action
  - justification
  - what
- id: slot
  storage: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  slot: '0x9'
  is: '0x000000000000000000000000a5c0c8e29645dac017ace5b7e3e6322086e77cdc'
  says: the stored whitelist signer is 0xa5c0…7cdc
  for:
  - justification
  - what
- id: signer-code
  code: '0xa5c0c8e29645dac017ace5b7e3e6322086e77cdc'
  is: empty
  says: the signer account has no code today
  for:
  - action
- id: state
  call: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  fn: sellingStep()(uint8)
  args: []
  is: '0'
  says: 'the sale step is Before: neither sale is open'
  for:
  - what
- id: supply
  call: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted
  for:
  - what
- id: step
  source: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  file: Ongaku.sol
  lines:
  - 2039
  - 2041
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale step
  for:
  - what
- id: owner
  call: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  fn: owner()(address)
  args: []
  is: '0xd4cf06ee9e632403f845aa2ceef3112d2b6f45f9'
  says: the owner is 0xd4cf…45f9
  for:
  - what
- id: owner-code
  nonce: '0xd4cf06ee9e632403f845aa2ceef3112d2b6f45f9'
  min: 20
  says: the owner account has sent transactions and is live
  for:
  - what
- id: who-sends
  source: '0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8'
  file: 'Ongaku.sol'
  line: 2014
  has: 'bytes32(uint256(uint160(msg.sender)))'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ff177169, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ongaku: the whitelist mint accepts only an ECDSA signature from signerAddressWL, written only by
    the constructor; not upgradeable. Moved to fixed-signer (PQ-17, INFORMATIONAL): the old note''s owner key is
    not the signer. Dormant: sale step Before, nothing minted; the owner (live) can open a sale. The refuter agreed
    on every part, including the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLMint (Ongaku.sol:2011-2016) recovers via ECDSA against signerAddressWL, set only in the constructor (1983), slot 9 = 0xa5c0\u20267cdc; step 0, supply 0 read on node"
  claims: "ce6716df15c5081c8a8e485f9ae1a99378163e003a725d61bae1e3e668767da6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "33e091f351e89dc37eed0bf624d37995dbdb38076d1124d9a13caf8617a94a26"
related: []
---

## What happens

Ongaku's whitelist mint accepts a buyer only with an ECDSA signature from one signer key, set once at deployment. No sale has started and nothing is minted; the owner can open either sale. If the signer's account takes real code, the whitelist mint stops. Minters can't make the key vouch.

## Evidence

- [WLMint](https://etherscan.io/address/0xff177169db6e023cf937a9cbfa33c7b87a6e8bf8#code) recovers the buyer's signature with ECDSA and reverts unless it matches the stored signer.

## Reviewer notes

### Mechanism

WLMint (Ongaku.sol, lines 2005-2021) requires sellingStep == WhitelistSale, recovers an eth_sign signature over msg.sender with OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271) and reverts unless it equals signerAddressWL. signerAddressWL (line 1957, private, storage slot 9 = 0xa5c0c8e29645dac017ace5b7e3e6322086e77cdc) is written only in the constructor (line 1983); no function assigns it and the contract has no proxy or upgrade path, so the key cannot be replaced. At the block sellingStep is Before (0) and totalSupply is 0; setStep (lines 2039-2041, onlyOwner) lets the owner, an EOA with nonce 20, open the whitelist sale or the public sale. The signer account has no code and nonce 0. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: WLMint calls only ECDSA.recover (lines 2011-2016), whose tryRecover calls ecrecover directly.
- Ruled out: a setter for signerAddressWL: the only assignment is in the constructor (line 1983); the facts read no proxy and upgradeable no.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA with all gas forwarded, and no other party holds a signature that is checked later; no transaction called the address in the 90 days to the block, per the row.
- Ruled out: a direct path for the signer: none, but buyers have publicSaleMint (lines 1992-2003) if the owner sets step 2.
- Ruled out: the old placement's reading that the signer is the owner: the recovered address is compared with signerAddressWL, a separate address from owner().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
