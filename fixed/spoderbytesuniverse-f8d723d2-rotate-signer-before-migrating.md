---
id: spoderbytesuniverse-f8d723d2-rotate-signer-before-migrating
format: 2
title: Spoder NFT allowlist mints stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  name: SpoderBytesUniverse
  code: verified
  code_url: https://etherscan.io/address/0xf8d723d289625b6cd001f9ecd1c613d140dd31c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  line: 1742
  has: return owner() == ecrecover(keccak256(abi.encodePacked(prefix, hash)),_v,_r,_s);
  says: the signature counts only when ecrecover returns the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: access
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  line: 1734
  has: require(isValidAccessMessage(msg.sender,_v,_r,_s), "Not Whitelisted");
  says: onlyValidAccess requires the owner's signature over the caller
  for:
  - evidence-1
  - what
- id: wlmint
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  line: 1623
  has: function whiteListMint(uint256 _count, uint8 _v, bytes32 _r, bytes32 _s) onlyValidAccess(_v, _r, _s) public
    payable {
  says: the allowlist mint needs the owner's signature
  for:
  - what
- id: freemint
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  line: 1663
  has: function freeMint(uint8 _v, bytes32 _r, bytes32 _s) onlyValidAccess(_v, _r, _s) public payable {
  says: the free mint for earlier holders needs the owner's signature
  for:
  - what
- id: rotate
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  lines:
  - 431
  - 434
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the owner role, which is the signing key, to another address
  for:
  - action
  - justification
- id: owner
  call: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  fn: owner()(address)
  is: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  says: the owner, whose signature the mints need
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  is: empty
  says: the owner is an account without code today, so its signatures count now
  for:
  - justification
  - what
- id: owner-live
  nonce: '0x254a338013cdc3d691bfbe00c5674581a746fa45'
  is: 75
  says: the owner key has sent 75 transactions and is live
  for:
  - what
- id: paused
  storage: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  slot: 18
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: _mainSalePaused is false and _whiteListPaused is true
  for:
  - what
- id: wl-inactive
  call: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  fn: isWhitelistSaleActive()(bool)
  is: false
  says: the allowlist sale is not active at the block
  for:
  - what
- id: pause-setter
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  lines:
  - 1584
  - 1585
  has: _whiteListPaused = _newPause;
  says: the owner can unpause the allowlist sale
  for:
  - what
- id: tx-wl
  tx: '0x751939fd2ed6bcba7481ef11dee753389a76b6e1a1fe991721123f6a9f5499d9'
  to: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  ok: true
  says: a whiteListMint call (selector 0xc73b9022) succeeded at block 13,602,509
  for:
  - evidence-2
- id: withdraw
  source: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  file: SpoderBytesUniverse.sol
  line: 1724
  has: _withdraw(PAYABLEWALLET, address(this).balance);
  says: the ETH held is sale proceeds that the owner withdraws to the payable wallet
  for:
  - whose
- id: wallet
  storage: '0xf8d723d289625b6cd001f9ecd1c613d140dd31c1'
  slot: 15
  is: '0x000000000000000000000000254a338013cdc3d691bfbe00c5674581a746fa45'
  says: the payable wallet is the owner's address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8d723d2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpoderBytes: allowlist and free mints accept only ecrecover == owner(), no ERC-1271; the owner,
    live with no code, can transfer ownership to a new key and unpause the allowlist. LOW to INFORMATIONAL migration
    notice (PQ-17); the free mint has no unsigned path, so not PQ-19. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint and freeMint accept only ecrecover == owner() (ecdsa, access, wlmint, freemint); owner is live and can transfer ownership (owner-live, rotate)"
  claims: "98f91b0fb31653a38387ffd82b2ee3d25a0c51c03124df61f3dc4e991651507e"
related: []
---

## What happens

This NFT sale lets allowlisted buyers mint, and holders of earlier Spoder NFTs mint free, only with an ECDSA signature by the owner. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The allowlist sale is paused; the owner can reopen it.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xf8d723d289625b6cd001f9ecd1c613d140dd31c1#code) accepts a mint signature only when ecrecover returns owner().
- [An allowlist mint](https://etherscan.io/tx/0x751939fd2ed6bcba7481ef11dee753389a76b6e1a1fe991721123f6a9f5499d9) passed this check in November 2021.

## Reviewer notes

### Mechanism

whiteListMint and freeMint carry the onlyValidAccess modifier (lines 1732-1736), which calls isValidAccessMessage(msg.sender, v, r, s) (lines 1738-1742): it hashes this contract's address and the caller, prefixes it as an eth_sign message and requires ecrecover to return owner(). There is no ERC-1271 path and no code-size branch. owner() is the Ownable slot 10, at the block the EOA 0x254a...fa45 (no code, nonce 75). transferOwnership (lines 431-434) lets the owner hand the role, and with it the signing key, to another address. Both signed functions also require _whiteListPaused == false; at the block slot 18 reads 0x0100, so the allowlist sale is paused and the main sale is open; supply is 137 of a cap of 200 (slot 14), and setPauseWhiteList (lines 1584-1586) lets the owner reopen it. The path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check: isValidAccessMessage compares the raw ecrecover result with owner() (line 1742); no signature library is used.
- Ruled out: a direct path for the same act: the open main sale, mint (line 1606), sells at the same price without a signature but gives no free mints to earlier holders and no owner-only mint exists, so the owner cannot grant allowlist mints by a direct call; this is not a signed shortcut beside a direct call.
- Ruled out: a closed path: the pause is an owner setting and the owner is a live EOA (nonce 75), and the cap of 200 is not reached (137 minted) and has a setter (setMaxSupply).
- Ruled out: a signature another party holds and relies on later: each allowlist signature is checked in the same call that mints, so nothing breaks with nobody migrating.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
