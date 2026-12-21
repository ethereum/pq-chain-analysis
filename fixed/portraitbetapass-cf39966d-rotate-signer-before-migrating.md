---
id: portraitbetapass-cf39966d-rotate-signer-before-migrating
format: 2
title: Beta pass mints stop if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can hand ownership to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  name: PortraitBetaPass
  code: verified
  code_url: https://etherscan.io/address/0xcf39966d2de5d1ee035b66504bcb701adc9dda47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29096202b0c50d4ef060bcd00979b38d438ad2c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: mint
  source: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  file: PortraitBetaPass.sol
  line: 1430
  has: _safeMint(msg.sender, tokenId);
  says: safeMint mints the pass to the caller
  for:
  - evidence-1
  - what
- id: match
  source: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  file: PortraitBetaPass.sol
  line: 1426
  has: require(recover(_message, _signature) == owner(), "Invalid signature");
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  file: PortraitBetaPass.sol
  line: 1463
  has: return ecrecover(_message, _v, _r, _s);
  says: recover calls the bare ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  file: PortraitBetaPass.sol
  lines:
  - 328
  - 331
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the current owner can hand ownership to a new non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  fn: owner()(address)
  is: '0x29096202b0c50d4ef060bcd00979b38d438ad2c4'
  says: the owner whose signature mints
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x29096202b0c50d4ef060bcd00979b38d438ad2c4'
  is: empty
  says: 'the owner has no code: a plain key that can sign and call transferOwnership'
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xcf39966d2de5d1ee035b66504bcb701adc9dda47'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so minting is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf39966d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PortraitBetaPass (verified NFT): safeMint mints a pass only when ecrecover returns owner(), even
    when the owner itself calls it, so there is no direct twin; no ERC-1271 path. The owner, an account without
    code, rotates the key with transferOwnership. An owner whose account takes real code stops all minting until
    ownership moves: PQ-17, INFORMATIONAL (was LOW), liveness. Live at the block: not paused, one pass per caller,
    no cap, window or phase. whose left empty (holds nothing). Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint requires recover()==owner() (PortraitBetaPass.sol:1426) via bare ecrecover (1463), no ERC-1271; transferOwnership rotates; paused() false and no cap or window: live"
  claims: "24d37ec2140d064bd78296eb5ceb13cba3840df7e2630eb0d586f24df0232f17"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint requires recover() == owner() through bare ecrecover (PortraitBetaPass.sol:1426,1463) with no ERC-1271; paused() is false with no cap or window: live, as stated"
  claims: "24d37ec2140d064bd78296eb5ceb13cba3840df7e2630eb0d586f24df0232f17"
related: []
---

## What happens

This beta pass mints one token to a caller only with a signature from the contract's owner, checked with ECDSA. Minting is open: the contract is not paused and the owner is a plain account. If the owner's account takes real code, no mint passes; an EIP-7702 delegation keeps working.

## Evidence

- [safeMint](https://etherscan.io/address/0xcf39966d2de5d1ee035b66504bcb701adc9dda47#code) requires the address recovered with ecrecover to equal owner().
- [transferOwnership](https://etherscan.io/address/0xcf39966d2de5d1ee035b66504bcb701adc9dda47#code) lets the current owner hand the signing role to a new address.

## Reviewer notes

### Mechanism

safeMint (lines 1413-1431) requires the caller to hold no pass, hashes the caller and a version number under the Ethereum signed-message prefix, and requires recover() to return owner() (line 1426). recover (lines 1441-1465) splits a 65-byte signature and calls ecrecover (line 1463); there is no ERC-1271 or code-size branch. The pass is then minted to the caller (line 1430). _beforeTokenTransfer (lines 1496-1514) requires the contract not to be paused (line 1511). The owner is the Ownable _owner; transferOwnership (lines 328-331, onlyOwner) replaces it, and pause/unpause (lines 1433-1439) are onlyOwner. There is no supply cap, window, nonce or expiry on the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a paused or closed mint: paused() is false at the block and the code has no cap, window or deadline on safeMint.
- Ruled out: a renounced owner or an owner that already has real code: owner() is an address with no code at the block.
- Ruled out: an ERC-1271 path or a direct owner mint: recover (lines 1441-1465) has none, and the only _safeMint call is in safeMint (line 1430).
- Ruled out: a proxy or copies: the address is a plain contract with no proxy and no other address runs this code per the study's tables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
