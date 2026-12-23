---
id: goldenkeysociety-e317e195-fixed-signer
format: 2
title: Golden Key Society's whitelist mints fail if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: whitelist mints fail once the signer key''s account takes real code, and the key cannot
  be replaced.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  name: GoldenKeySociety
  code: verified
  code_url: https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a successor with a new signer key before that key's account takes real code; this contract cannot
  change its key.
evidence_level: source
checks:
- id: signer
  storage: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  slot: 10
  is: '0x00000000000000000000000015f267001c5d5a2b092833695521839e86fff89a'
  says: the signer key sits in slot 10 and is not zero
  for:
  - justification
  - what
- id: ctor
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1184
  has: signerAddress = _signerAddress;
  says: the constructor sets the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: read
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1225
  has: return (recoverSigner(message, sig) == signerAddress);
  says: the signature check compares the recovered address with the key
  for:
  - evidence-1
  - what
- id: recover-fn
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1231
  has: return ecrecover(message, v, r, s);
  says: the recovery is an ecrecover call
  for:
  - what
- id: gas-call
  bytecode: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  has: 6020604051602081039080840390855afa15
  says: the recovery call forwards the gas left (GAS before STATICCALL)
  for:
  - notes
- id: no-setter
  selector: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: setSigner(address)
  absent: true
  says: no function named setSigner(address)
  for:
  - action
- id: no-upgrade
  selector: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo(address) function
  for:
  - action
- id: no-1271
  selector: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature function
  for:
  - notes
- id: impl-slot
  storage: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: owner
  call: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: owner()(address)
  is: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
  says: the owner is 0x0084b4fe
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
  is: 294
  says: the owner account has sent 294 transactions by the block
  for:
  - evidence-2
- id: paused
  call: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: pause()(bool)
  is: true
  says: the mint is paused at the block
  for:
  - evidence-2
  - justification
- id: wl-off
  call: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: whiteListSale()(bool)
  is: false
  says: the whitelist sale is shut at the block
  for:
  - evidence-2
- id: pub-off
  call: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  fn: publicSale()(bool)
  is: false
  says: the public sale is shut at the block
  for:
  - evidence-2
  - what
- id: toggle-pause
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1296
  has: function togglePause() public onlyOwner {
  says: only the owner can toggle the pause
  for:
  - evidence-2
- id: toggle-wl
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1301
  has: function toggleWhiteListSale() public onlyOwner {
  says: only the owner can toggle the whitelist sale
  for:
  - evidence-2
- id: toggle-pub
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1306
  has: function togglePublicSale() public onlyOwner {
  says: only the owner can toggle the public sale
  for:
  - evidence-2
- id: mint-sender
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1196
  has: require(tx.origin == msg.sender,
  says: the mint's caller is the sender of the transaction
  for:
  - what
- id: mint-branch
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1205
  has: if(isValidData(msg.sender, sig) == true) {
  says: a valid signature takes the whitelist branch
  for:
  - what
- id: pub-gate
  source: '0xe317e195493a5fee488929b3ec7a9ac05ee1800e'
  file: GoldenKeySociety.sol
  line: 1213
  has: require(publicSale,
  says: the other branch needs the public sale to be open
  for:
  - what
- id: eip-spec
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'amended text: no address for an account with real code unless it vouches; EIP-7702 delegations are exempt;
    only its own code writes a vouch'
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x15f267001c5d5a2b092833695521839e86fff89a'
  is: empty
  says: the signer key holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x15f267001c5d5a2b092833695521839e86fff89a'
  is: 0
  says: the signer key has sent no transactions at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e317e195, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence_level: ''source'' understates the evidence. The header facts rest on on-chain reads at
    the block (the signer slot, the owner, pause and both sales), which rank above source in the header''s own order,
    so ''onchain'' is the stronger label. Non-blocking: every sentence of the card holds either way. (the card was
    edited after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GoldenKeySociety (verified, not a proxy): mint checks an ECDSA signature against signerAddress set
    only in the constructor (lines 1184, 1225, 1231); no setter, no upgrade, no ERC-1271. At the block signer 0x15f2
    has no code and nonce 0, owner 0x0084 is an EOA with nonce 294, pause is true, whitelist and public sales are
    false, and the contract holds no ETH or priced tokens. Minters submit vouchers and cannot make the key vouch:
    unfixed third-party, INFORMATIONAL, impact liveness. Reopened to reword reviewer notes; re-verified and settled
    kept.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mint checks an ECDSA signature against signerAddress set only in the constructor, with no setter, upgrade or ERC-1271; minters submit vouchers and cannot make the key vouch, so unfixed: third-party is right; the key and owner are EOAs at the block."
  claims: "2253b3c5e4cacb77bacf488d9893c31429ad8a509e91a8ce17f228659a24d044"
related: []
---

## What happens

Whitelist mints need a signature from one signer key, set at deployment. If that key's account takes real code, its signatures fail unless it vouches; EIP-7702 delegations still work. Minters send signatures; a failed one loses the mint while public sale is shut, and they cannot make the key vouch.

## Evidence

- [The verified source](https://etherscan.io/address/0xe317e195493a5fee488929b3ec7a9ac05ee1800e#code): the key is set in the constructor (line 1184) and compared at line 1225.
- [The owner's account](https://etherscan.io/address/0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa) is live. At this block the mint is paused and both sales are shut; the owner can reopen them.
- [The amended EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md): an account with real code returns no address unless it vouches for the call.

## Reviewer notes

### Mechanism

The mint passes the signature to isValidData (lines 1223-1226), which compares the address ecrecover returns for keccak256 of the minter's address with signerAddress. signerAddress is assigned only in the constructor (line 1184). Slot 10 holds it at the block, nonzero, so a failed recovery (zero) never matches. The owner's functions (lines 1284-1314) change the URI, the prices, the sale flags and the payout; none sets the key. There is no upgrade function and the implementation slot is empty. A valid signature takes the whitelist branch (lines 1205-1210). An invalid one falls to the public branch, which requires publicSale (line 1213), so while publicSale is false the mint reverts. At the block pause is true and whiteListSale and publicSale are false: the mint is dormant. The owner account has sent 294 transactions by the block and can call togglePause, toggleWhiteListSale or togglePublicSale (lines 1296-1309). Under the amended text an account with real code (not a delegation) recovers only if its own code has written a vouch in the same transaction. The minter sends the mint (tx.origin == msg.sender, line 1196), so minters lose and cannot make the key vouch. The recovery call forwards the gas left (bytecode check), so no fixed gas amount applies. The key has no code and no transactions at the block; its holder is not identified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the contract has no ERC-1271 function (check no-1271) and asks the key only through ecrecover (lines 1225 and 1231).
- Ruled out: setter: no function sets the key under a setter name (check no-setter); the owner's functions do not write it (lines 1284-1314); no upgrade function (check no-upgrade) and an empty implementation slot (check impl-slot).
- Ruled out: key-state: the key is nonzero at the block (check signer); its account has no code (check signer-code) and has sent no transactions (check signer-nonce). It is neither a contract nor an account with no key.
- Ruled out: path-closed: not closed. The mint is paused and both sales are shut, but the owner, who is live, can reopen them (checks owner, owner-nonce, toggle-pause, toggle-wl, toggle-pub). The card calls it dormant.
- Ruled out: direct-path: the source has no other mint path. The whitelist branch needs a signature; the public branch needs publicSale (lines 1205-1213).
- Ruled out: gas: the recovery call forwards the gas left (check gas-call), so no fixed gas amount applies and the gas notice does not reach this contract.
- Ruled out: replays: the dossier lists no replay for this address, so none is cited. No failure at a sender's gas limit is claimed.
- Ruled out: value: the tool reads 0 ETH and no priced token at the block. The card says nothing about unpriced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
