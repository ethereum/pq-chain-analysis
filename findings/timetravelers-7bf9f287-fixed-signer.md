---
id: timetravelers-7bf9f287-fixed-signer
format: 2
title: The signing key for whitelistMint is fixed and cannot be replaced
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  name: TimeTravelers
  code: verified
  code_url: https://etherscan.io/address/0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6e31efe0b44f4c8fb92fd36b4ee4688281ef277'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Have the key holder keep that account as a plain key; to rotate, a new contract is needed.
evidence_level: source
checks:
- id: name
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: TimeTravelers.sol
  line: 26
  has: contract TimeTravelers is
  says: the contract is named TimeTravelers
  for:
  - name
- id: verify
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: TimeTravelers.sol
  line: 59
  has: require(verifyTokenForAddress(_salt, _token, msg.sender), "Unauthorized");
  says: whitelistMint requires the signed token to verify
  for:
  - evidence-1
- id: cmp
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: SignedTokenVerifier.sol
  line: 51
  has: return getAddress(_salt, _token, _address) == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: setter
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: SignedTokenVerifier.sol
  lines:
  - 17
  - 18
  has: function _setSigner(address _newSigner) internal {
  says: the signer setter is internal
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: TimeTravelers.sol
  line: 40
  has: _setSigner(_signer);
  says: the constructor sets the signer
  for:
  - notes
- id: signer
  storage: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  slot: '0xa'
  is: '0x0000000000000000000000018d10505d63581a18063bb1c94cb6e3caefd4c901'
  says: slot 10 holds the signer address in its low 20 bytes (the next byte is another flag)
  for:
  - justification
  - what
- id: code
  code: '0x8d10505d63581a18063bb1c94cb6e3caefd4c901'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: nonce
  nonce: '0x8d10505d63581a18063bb1c94cb6e3caefd4c901'
  is: 0
  says: the signer account has sent no transaction
  for:
  - action
- id: wl
  call: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  fn: wlPaused()(bool)
  args: []
  is: 'false'
  says: the whitelist round is not paused
  for:
  - what
- id: cap
  call: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  fn: maxSupply()(uint256)
  args: []
  is: '222'
  says: the cap is 222
  for:
  - what
- id: supply
  call: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  fn: totalSupply()(uint256)
  args: []
  is: '222'
  says: supply is 222
  for:
  - what
- id: owner
  call: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  fn: owner()(address)
  args: []
  is: '0xf6e31Efe0b44F4c8Fb92fd36B4Ee4688281EF277'
  says: the owner
  for:
  - what
- id: setmax
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: TimeTravelers.sol
  lines:
  - 97
  - 98
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner {
  says: only the owner can change the cap
  for:
  - what
- id: who-sends
  source: '0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423'
  file: 'TimeTravelers.sol'
  line: 59
  has: 'require(verifyTokenForAddress(_salt, _token, msg.sender), "Unauthorized");'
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
reviews:
- who: r-0x7bf9f287, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner or admin can replace; the signer''s account state and the live/dormant/closed state are stated from checks;
    refuter agreed, no objections (808e27b5: the refuter was unsure only because the authorised-signer list cannot
    be enumerated through the gateway).'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _setSigner (SignedTokenVerifier.sol:17) is called only at TimeTravelers.sol:40; whitelistMint (line 57) needs supply+1<=maxSupply and supply equals cap 222, so dormant"
  claims: "637eb285a0787e7aa99927c2e328e08eaa58f6d305055a9500aa839b1a1b8e0c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "f0d2fe46f445084f0b4b383ad3f867014814eb4fd632aa62a7cff8a69b4d3745"
related: []
---

## What happens

whitelistMint recovers an ECDSA signature and compares it with one stored signer address. That address is set only in the constructor, and the signer account has no code. The path is dormant: supply equals the cap, and only the owner can raise it. Minters can't make the key vouch.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x7bf9f287e6b9f6c69d0b2f1f97b53882a12d2423#code) requires the recovered address to equal the stored signer.

## Reviewer notes

### Mechanism

verify: whitelistMint calls the signer check. cmp: the recovered address is compared with the stored signer. ecdsa: recovery is ECDSA only. setter: the only write is the internal setter, called from the constructor (call site check ctor). signer/code/nonce: the stored signer, its code and nonce. wl, cap, supply, owner, setmax: the state of the path. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ecdsa shows ECDSA recovery only and cmp shows a plain address comparison.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
