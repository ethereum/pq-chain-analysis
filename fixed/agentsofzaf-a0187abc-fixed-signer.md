---
id: agentsofzaf-a0187abc-fixed-signer
format: 2
title: Mint signing key cannot be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Mints need the key only in the first two sale states; the owner sets the state, which today needs no signature."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  name: AgentsOfZAF
  code: verified
  code_url: https://etherscan.io/address/0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e7c22d084a6c1d7d88a22c8a4193bd9ecca4d7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  file: contracts/AgentsOfZAF.sol
  line: 292
  has: return ECDSA.recover(digest, signature) == _addresses.signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  file: contracts/AgentsOfZAF.sol
  line: 217
  has: if (saleState == SaleState.PREMINT || saleState == SaleState.IMMUNITY_BOOST) {
  says: the signature is checked only in the first two sale states
  for:
  - evidence-2
  - what
- id: ctor
  source: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  file: contracts/AgentsOfZAF.sol
  line: 129
  has: _addresses.signer = addresses.signer;
  says: the constructor sets the signer; no other line of the file writes it
  for:
  - evidence-3
  - justification
  - what
- id: slot
  storage: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  slot: '0x17'
  is: '0x000000000000000000000000efc1ae92bc3d95707d07d39eb667f0314d99fcf6'
  says: the signer slot holds this key (the treasury is in the next slot)
  for:
  - justification
  - what
- id: signercode
  code: '0xefc1ae92bc3d95707d07d39eb667f0314d99fcf6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: state
  call: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  fn: getSaleState()(uint8)
  is: 4
  says: the sale is in state 4, which needs no signature
  for:
  - justification
  - what
- id: setstate
  source: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  file: contracts/AgentsOfZAF.sol
  line: 192
  has: function setSaleState(SaleState saleState) external onlyOwner {
  says: the owner sets the sale state, so a signed state can be opened again
  for:
  - what
- id: owner
  call: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  fn: owner()(address)
  is: '0x2e7c22d084a6c1d7d88a22c8a4193bd9ecca4d7b'
  says: the owner that sets the sale state
  for:
  - what
- id: "who-sends"
  source: "0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b"
  file: "contracts/AgentsOfZAF.sol"
  line: 200
  has: "function mintAgents(bytes memory signature, MintKey calldata mintKey) external payable doesNotExceedMaxSupply(mintKey.quantity) {"
  says: "mintAgents does not test its sender: any account can send it with the signature"
  for:
  - what
  - justification
  - notes
- id: setopen
  call: '0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b'
  fn: setSaleState(uint8)()
  args: [4]
  from: '0x2e7c22d084a6c1d7d88a22c8a4193bd9ecca4d7b'
  is: '0x'
  says: the owner can set the last sale state, which needs no signature, by a direct call
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a0187abc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Mint signing key cannot be replaced before its account takes real code. Mints in the two early sale
    states need a signature from one stored signer key. Nothing replaces that key, so signed mints stop if its account
    takes real code; an EIP-7702 delegation keeps working. The sale is now in its last, unsigned state; the owner
    can set a signed one again. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the signed mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "aa93fd8fb8ac17a51abf807d7dfd747fb730cc467f72a4e0674ccd889017df7f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends setSaleState, a direct call, and mintAgents then mints without asking for the key's signature; no wallet has to vouch."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's direct setSaleState opens a state where mintAgents skips verify (gate, setopen, state), so no vouch is needed; the sale is in that state at the block"
  claims: "2689a2ffb1dd8a2f1168ae7a2106d4988e124b063e4d042dfd2b9adc1e735909"
related: []
---

## What happens

Mints in the first two sale states need a signature from a key that nothing replaces, so they stop if its account takes real code. The owner can set a later state by a direct call, and the same function then mints without a signature. The sale is in its last state, which needs none.

## Evidence

- [verify](https://etherscan.io/address/0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b#code) compares the recovered address with the stored signer.
- [mintAgents](https://etherscan.io/address/0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b#code) asks for the signature only in the first two sale states.
- The [constructor](https://etherscan.io/address/0xa0187abcadbbc15f2cb553dc05736ce4e28fb26b#code) is the only place that writes the signer.

## Reviewer notes

### Mechanism

mintAgents (AgentsOfZAF.sol 200-229) checks verify() only when the sale state is PREMINT or IMMUNITY_BOOST (217-219). verify (275-293) returns ECDSA.recover(digest, signature) == _addresses.signer. _addresses.signer is written once, in the constructor (129); no other line of the file assigns it, and the contract is not a proxy and has no delegatecall. At the block the signer (storage slot 23, next to the treasury at 24) is an account without code. Under EIP-8151 recover would return nothing for it once it holds real code, so every signed mint reverts with InvalidSignature. The owner (an account without code, nonce 14) can only change the sale state (192-194) and the treasury, prices, royalty and URI; nothing replaces the signer. Amended text: minters cannot make the key vouch, but the owner's setSaleState moves the sale to a state where mintAgents skips verify, so the mint needs no signature: covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: the sale state is 4 (LAST_MINUTE_SURVIVOR), which needs no signature, but the owner can call setSaleState back to a signed state (line 192), so the path is dormant, not closed.
- Ruled out: direct-path: in state 4 anyone mints without a signature; in states 1 and 2 no unsigned path exists.
- Ruled out: erc1271: verify has no ERC-1271 branch (lines 275-293).
- Ruled out: setter: the old row said a function replaces the key; it does not, so the root issue is fixed-signer. The owner functions replace only the treasury.
- Ruled out: value: the contract holds no ETH at the block; no funds are at stake, only the ability to run signed mints.
- Ruled out: breaks-by-itself: nothing here fails under EIP-8151 unless the signer moves its account to real code; the dossier lists no replay.
- Simulated at the block: mintAgents with an empty signature, state 4 and the 0.024 ETH price mints; 3,042 tokens are left.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: moved to fixed/: the owner can switch the signature check off by direct calls (#5040).
