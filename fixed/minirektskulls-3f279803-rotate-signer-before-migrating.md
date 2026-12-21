---
id: minirektskulls-3f279803-rotate-signer-before-migrating
format: 2
title: Lil Skulls whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint ended in 2023; if an upgrade reopens it, the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  name: MiniRektSkulls
  code: verified
  code_url: https://etherscan.io/address/0x1d233d59705021b314e2322dc2ade17877e0836d#code
  proxy_of: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x93eaaa1d70fd213df09fef51111cd686446633ad'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setSigner before its account takes real code, if an upgrade ever reopens
  the mint.
evidence_level: source
checks:
- id: recover
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  line: 3270
  has: 'require(_hashTypedDataV4(hash).recover(signature) == signer, "Lil Skulls: Invalid sign");'
  says: wlMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: mint-to
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  line: 3276
  has: _mint(msg.sender, quantity);
  says: a whitelist mint goes to the buyer
  for:
  - whose
- id: setter
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  lines:
  - 3319
  - 3321
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: wl-window
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  line: 3261
  has: 'require(block.timestamp <= wlEndTime, "Lil Skulls: Wl time is out");'
  says: wlMint reverts after wlEndTime
  for:
  - evidence-2
  - justification
  - what
- id: start-once
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  lines:
  - 3306
  - 3309
  has: require(!isStarted);
  says: start, which sets wlEndTime, runs only while the sale has not started
  for:
  - evidence-2
  - justification
  - what
- id: max
  source: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  file: MiniRektSkulls.sol
  line: 3225
  has: uint256 public constant MAX_SUPPLY = 6666;
  says: the supply cap is 6,666
  for:
  - what
- id: signer
  call: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  fn: signer()(address)
  is: '0xC98365eB523A012424acA6e778D75f1B1E519292'
  says: one signer key is stored
  for:
  - what
- id: started
  call: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  fn: isStarted()(bool)
  is: 'true'
  says: the sale has started, so start cannot run again
  for:
  - evidence-2
  - what
- id: wl-end
  call: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  fn: wlEndTime()(uint256)
  is: '1683832091'
  says: the whitelist window ended on 2023-05-11
  for:
  - evidence-2
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's time is past the window's end
  for:
  - what
- id: supply
  call: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  fn: totalSupply()(uint256)
  is: '6666'
  says: all 6,666 tokens are minted
  for:
  - what
- id: owner
  call: '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  fn: owner()(address)
  is: '0xE43cA851127eac897AC4e766976E3a7a7aD7339d'
  says: the owner who can call setSigner
  for:
  - action
- id: owner-nonce
  nonce: '0xe43ca851127eac897ac4e766976e3a7a7ad7339d'
  min: 146
  says: the owner's account has sent transactions and is live
  for:
  - action
- id: pa-admin
  call: '0x93eaaa1d70fd213df09fef51111cd686446633ad'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x3f27980364d5cef148ec7d1c572d4a13e5f746df'
  is: '0x93eAaA1D70Fd213Df09FEf51111cd686446633AD'
  says: this ProxyAdmin administers the proxy and can upgrade it
  for:
  - what
- id: pa-owner
  call: '0x93eaaa1d70fd213df09fef51111cd686446633ad'
  fn: owner()(address)
  is: '0xE43cA851127eac897AC4e766976E3a7a7aD7339d'
  says: the ProxyAdmin is owned by the same live account, which can upgrade the proxy
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no1271-shift
  bytecode: '0x1d233d59705021b314e2322dc2ade17877e0836d'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3f279803, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MiniRektSkulls proxy: wlMint takes an ECDSA signature from the one stored signer (no ERC-1271); the
    owner, a live account, can replace it with setSigner. Sold out and the window ended, so only an upgrade by the
    ProxyAdmin (owned by that same live account) could reopen it: dormant under patterns.md. PQ-17, INFORMATIONAL.
    Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wlMint requires recovery == stored signer (MiniRektSkulls.sol:3270), setSigner is onlyOwner; window ended 2023, start() runs once, supply at cap: dormant as stated."
  claims: "fc226a00f6322c6f38492b65d297fa3e97c48d762436d41735917b451abe7ca2"
related: []
---

## What happens

Lil Skulls mints whitelist tokens only with one stored signer key's ECDSA signature. If that key's account takes real code, those mints fail; an EIP-7702 delegation keeps working. The mint is dormant: its window closed in May 2023 and all 6,666 tokens exist; only a proxy upgrade could reopen it.

## Evidence

- [wlMint](https://etherscan.io/address/0x1d233d59705021b314e2322dc2ade17877e0836d#code) requires the recovered address to equal the stored signer; setSigner lets the owner replace it.
- [wlMint](https://etherscan.io/address/0x1d233d59705021b314e2322dc2ade17877e0836d#code) reverts after wlEndTime, and start(), which sets it, runs only once.

## Reviewer notes

### Mechanism

The proxy runs MiniRektSkulls. wlMint (lines 3257-3280) hashes (limit, msg.sender) with EIP-712, recovers the signature with OpenZeppelin ECDSA (ecrecover) and requires it to equal the stored signer (line 3270), then mints to the caller. setSigner (lines 3319-3321, onlyOwner) replaces signer; the owner 0xe43c...339d is an account without code with nonce 146. The signer 0xc983...9292 has no code and nonce 0. wlMint also requires isStarted and block.timestamp <= wlEndTime (line 3261); wlEndTime is 1683832091 (2023-05-11) and the block's timestamp is 1794969479. start() (line 3307) requires !isStarted and isStarted is true, and no other function writes wlEndTime. totalSupply is 6666 = MAX_SUPPLY, so quantity becomes 0 and _mint reverts; there is no external burn. The path can reopen only by an upgrade: the ProxyAdmin 0x93ea...33ad, owned by the same live account, can call upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the implementation's code.
- Ruled out: closed for good: wlEndTime and isStarted cannot be reset by any function, but the ProxyAdmin owner, a live account, can upgrade the proxy, so the path is dormant, not closed.
- Ruled out: an unused implementation: this row is the proxy in use, initialized (owner and signer set, 6,666 tokens minted).
- Ruled out: a fixed gas amount or a rechecked signature: the recovery uses the ecrecover builtin with all gas, and a whitelist allowance is spent at once by its holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
