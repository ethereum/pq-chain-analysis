---
id: darkhunters-73b755bd-fixed-signer
format: 2
title: Dark Hunters whitelist mints stop if their fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  name: DarkHunters
  code: verified
  code_url: https://etherscan.io/address/0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3181763719cf07c772ef8cf924424fb94d2d1858'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 46
impact: liveness
unfixed: third-party
action: Open the unsigned public sale instead of whitelist mints if the signer's account ever takes real code.
evidence_level: source
checks:
- id: name
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2298
  has: contract DarkHunters is ERC721AQueryable, ERC721ABurnable, Ownable {
  says: the verified contract is named DarkHunters
  for:
  - name
- id: recover
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2437
  has: return messageHash.toEthSignedMessageHash().recover(_signature);
  says: _isMessageValid recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2342
  has: require(_isMessageValid(signature,msg.sender) == _signer, "account is not whitelisted");
  says: whitelistMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 546
  - 549
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an error, which recover turns into a revert
  for:
  - what
- id: signer-line
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2314
  has: address private _signer = 0xde2640283e70c539FFaA0e0d8d24718Dfd7A60d5;
  says: the signer is written at deployment; it is the only assignment to _signer in the source
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  slot: 18
  is: '0x000000000000000000000000de2640283e70c539ffaa0e0d8d24718dfd7a60d5'
  says: the stored signer at the block is the deployment key
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xde2640283e70c539ffaa0e0d8d24718dfd7a60d5'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: no-1271
  bytecode: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: cap-guard
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2341
  has: require(totalSupply() < maxSupply, "whitelist mint reached max supply");
  says: a signed mint needs supply below the cap
  for:
  - what
- id: window-guard
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  line: 2343
  has: require(isWhitelistSalesActive(), "sales is not active");
  says: a signed mint needs the whitelist window open
  for:
  - what
- id: minted
  call: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  fn: totalSupply()(uint256)
  is: '2222'
  says: 2,222 tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: cap
  call: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  fn: maxSupply()(uint256)
  is: '2222'
  says: the cap is 2,222, so supply is at the cap
  for:
  - evidence-2
  - justification
  - what
- id: window-end
  call: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  fn: whitelistEndTimestamp()(uint256)
  is: '1675962000'
  says: the whitelist window ended on 2023-02-09
  for:
  - what
- id: window-off
  call: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  fn: isWhitelistSalesActive()(bool)
  is: 'false'
  says: the whitelist window is closed at the block
  for:
  - evidence-2
  - justification
  - what
- id: set-cap
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 2401
  - 2403
  has: function setMaxSupply(uint _maxSupply) external onlyOwner {
  says: the owner can change the cap
  for:
  - evidence-3
  - justification
  - what
- id: set-window
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 2426
  - 2429
  has: function setWhitelistStartTimestamp( uint _startTimestamp, uint _endTimestamp ) external onlyOwner {
  says: the owner can set the whitelist window
  for:
  - evidence-3
  - justification
  - what
- id: set-public
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 2421
  - 2424
  has: function setPublicStartTimestamp( uint _startTimestamp, uint _endTimestamp ) external onlyOwner {
  says: the owner can set the public sale window
  for:
  - action
  - evidence-3
  - what
- id: public-mint
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 2327
  - 2338
  has: function mint(uint _amount) external payable {
  says: the public mint takes no signature
  for:
  - action
  - what
- id: withdraw
  source: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  file: Contrato.sol
  lines:
  - 2431
  - 2432
  has: function withdrawAll() external onlyOwner {
  says: only the owner withdraws the mint payments
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  fn: owner()(address)
  is: '0x3181763719CF07c772EF8cF924424fb94D2D1858'
  says: the owner is set
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x3181763719cf07c772ef8cf924424fb94d2d1858'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x3181763719cf07c772ef8cf924424fb94d2d1858'
  is: 29
  says: the owner has sent 29 transactions
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: past-mint
  tx: '0xa9d74ebcec65eb8b633299f32f02f88b1986daaf2453d310693b8cea46104342'
  to: '0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511'
  ok: true
  says: a whitelistMint call (selector 0x08e3f868) to this contract succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511"
  file: "Contrato.sol"
  line: 2345
  has: "require(msg.value >= (_amount - _mintWhitelistFreeAmount(msg.sender)) * whitelistPrice, \"invalid mint price\");"
  says: "whitelistMint acts for its sender: allowlisted buyers send it with the signature"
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
reviews:
- who: r-73b755bd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DarkHunters: the whitelist signer is fixed at deployment (no setter), so fixed-signer, PQ-17 INFORMATIONAL;
    dormant (sold out, window ended), the owner can reopen. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DarkHunters: whitelist mint trusts one ECDSA key fixed at deployment; dormant (sold out, window ended) and the owner can reopen; unsigned public sale is the fallback. PQ-17 fixed-signer INFORMATIONAL."
  claims: "98c91d280297ef6fcee0a4a90d1503ff8a6743f5f98db9eb67f13ef13b2230fe"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer written once at line 2314, no setter, no 1271; the whitelist window is closed and sold out, and a refused mint holds no funds. Reopen by the live owner is checked."
  claims: "8d7a26900fbe58c20f8494eb9533c9100e15e6c764e884f7ca0b2887e866942f"
related: []
---

## What happens

Whitelist mints need an ECDSA signature of one key set at deployment; no function replaces it. If its account takes real code, they fail and whitelisted buyers can't make it vouch. The window closed in 2023 with supply sold out; the owner can reopen both.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x73b755bdbfb1d9b5d2cc2d2c1bd3f28ba63cb511#code) requires the recovered ECDSA signer to equal a key written at deployment, which no function changes.
- [A whitelist mint](https://etherscan.io/tx/0xa9d74ebcec65eb8b633299f32f02f88b1986daaf2453d310693b8cea46104342) succeeded; the supply now equals its 2,222 cap and the whitelist window is closed.
- The [owner](https://etherscan.io/address/0x3181763719cf07c772ef8cf924424fb94d2d1858), an account without code, can raise the cap, move the sale windows and withdraw the ETH.

## Reviewer notes

### Mechanism

whitelistMint (lines 2340-2352) recovers the signer of keccak256(this, msg.sender) with OpenZeppelin ECDSA.recover (line 2437), which reverts when ecrecover returns zero (lines 546-549, 482-486), and requires it to equal _signer (line 2342). _signer is initialised at line 2314 (storage slot 18 holds 0xde26...60d5 at the block) and no function writes it; the contract is not a proxy. The function also requires totalSupply < maxSupply (line 2341) and the whitelist window (lines 2343, 2365-2367). At the block totalSupply = maxSupply = 2,222 and the window ended at 1675962000 (February 2023). The owner (an EOA with nonce 29) can reopen both with setMaxSupply (line 2401) and setWhitelistStartTimestamp (line 2426), and can open the unsigned public mint (lines 2327-2338) with setPublicStartTimestamp (line 2421). Under EIP-8151 a signer whose account has real code recovers nothing and whitelistMint reverts; an EIP-7702 delegation still recovers. The signer address has no code and nonce 0. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a setter or upgrade that replaces the signer: no function writes _signer and the address is not a proxy, so the row's old root issue (a replaceable signer) does not fit; this is a fixed signer.
- Ruled out: the path being closed for good: the owner is a live account without code and can raise maxSupply and reset the whitelist window.
- Ruled out: a gas or rated effect: ECDSA.recover uses the ecrecover builtin with all gas forwarded; nothing breaks unless the signer's account takes real code.
- Ruled out: copies or proxies: the dossier lists no copies, proxies or dependents for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
