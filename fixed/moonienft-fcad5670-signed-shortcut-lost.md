---
id: moonienft-fcad5670-signed-shortcut-lost
format: 2
title: MOONIE holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  name: MoonieNFT
  code: verified
  code_url: https://etherscan.io/address/0xfcad5670e2b932dfbb9382444bae977e2c2f24b8#code
  copies: 2
  family: 5108ab61f998629a4106c9e30003c172
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; calling transferFrom directly keeps
  working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: relay-verify
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 1999
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay checks the user's signature
  for:
  - evidence-1
  - what
- id: verify-user
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2050
  has: signer ==
  says: the recovered signer must be the user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2051
  has: ecrecover(
  says: the relay recovers the signer
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2013
  has: address(this).call(
  says: the relay calls the contract itself
  for:
  - evidence-1
  - what
- id: relay-append
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2014
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay appends the user
  for:
  - evidence-1
- id: sender-override
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2228
  has: return ContextMixin.msgSender();
  says: _msgSender is the ContextMixin one
  for:
  - evidence-1
  - justification
  - what
- id: mixin-self
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 2072
  has: if (msg.sender == address(this)) {
  says: the appended user is read inside the self-call
  for:
  - evidence-1
  - what
- id: twin-body
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 725
  has: function transferFrom(
  says: transferFrom is open to a direct call
  for:
  - action
  - evidence-2
- id: twin-sender
  source: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  file: MoonieNFT.sol
  line: 731
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom checks _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xfcad5670e2b932dfbb9382444bae977e2c2f24b8'
  fn: symbol()(string)
  is: MOONIE
  says: the symbol
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-fcad5670, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoonieNFT (MOONIE), used at its own address: executeMetaTransaction (MoonieNFT.sol 1985) checks
    verify(userAddress, ...) (1999), which requires the signer recovered by ecrecover (2051) to be the user (2050);
    it self-calls (2013) with the user appended (2014), and _msgSender returns ContextMixin.msgSender() (2228),
    which reads the appended user inside the self-call (2072). transferFrom (725) is a public direct call that checks
    the owner or an approved caller against _msgSender() (731), so a holder whose account takes real code loses
    only the relayed way. No ERC-1271 selector in the runtime code; not a proxy; totalSupply is 0 at block 26438999.
    INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter agreed
    with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks the user's signature via ecrecover (MoonieNFT.sol 1999, 2050, 2051) and self-calls with the user appended (2013, 2014), read by ContextMixin.msgSender (2228, 2072); transferFrom (725) is a public direct call checking _msgSender() (731)"
  claims: "c44208e8c0a5504b149be5cca5ce5104a30a3c3020a5d5cb965e50eee690367f"
related: []
---

## What happens

MoonieNFT lets a relayer run a holder's call through executeMetaTransaction, which checks the holder's ECDSA signature and acts as that holder. A holder whose account takes real code loses relayed calls, but can still call transferFrom directly; an EIP-7702 delegation keeps the relay.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfcad5670e2b932dfbb9382444bae977e2c2f24b8#code) requires the signature of userAddress, calls the contract itself and appends the user, which _msgSender reads through ContextMixin.
- [transferFrom](https://etherscan.io/address/0xfcad5670e2b932dfbb9382444bae977e2c2f24b8#code) lets the owner or an approved caller transfer, checking _msgSender(), so a direct call acts for the caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (MoonieNFT.sol, line 1985) checks verify(userAddress, ...) (1999), which requires the signer recovered by ecrecover (2051) to be the user (2050). It then calls address(this) (2013) with the user appended (2014). MoonieNFT overrides _msgSender (2222) to return ContextMixin.msgSender() (2228), which reads the appended user when msg.sender is the contract (2072). transferFrom (725) lets the owner or an approved caller transfer, checking _msgSender() (731), and is public. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: the relay not acting as the user: _msgSender is the ContextMixin one, which reads the appended user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
