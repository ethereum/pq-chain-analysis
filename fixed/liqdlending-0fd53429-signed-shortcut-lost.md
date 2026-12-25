---
id: liqdlending-0fd53429-signed-shortcut-lost
format: 2
title: A signer with real code loses the counterparty-submitted loan start
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the counterparty sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  name: LiqdLending
  code: verified
  code_url: https://etherscan.io/address/0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have signers start loans before their account takes real code, or call createLoan themselves with the counterparty's
  signature.
evidence_level: source
checks:
- id: loan
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  lines:
  - 52
  - 57
  has: function createLoan(LoanPayload memory _payload, bytes memory _sig)
  says: createLoan is the loan entry point
  for:
  - what
- id: sender
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  lines:
  - 78
  - 90
  has: if (msg.sender == _payload.borrower) {
  says: createLoan accepts only the borrower or lender as caller
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: rec
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  line: 80
  has: ECDSA.recover(messageHash, _sig) == _payload.lender,
  says: createLoan recovers the lender with ECDSA
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  lines:
  - 80
  - 86
  has: ECDSA.recover(messageHash, _sig) == _payload.borrower,
  says: the recovered signer must equal the other party
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ecdsa
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  line: 80
  has: ECDSA.recover(messageHash, _sig) == _payload.lender,
  says: ECDSA.recover is used for the signature check
  for:
  - evidence-1
  - evidence-2
  - what
- id: offer
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  lines:
  - 100
  - 108
  has: require(msg.sender == _payload.borrower, "The caller is not borrower");
  says: createCOffer requires the borrower to call
  for:
  - notes
- id: offer-cmp
  source: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  file: contracts/LiqdLending.sol
  lines:
  - 126
  - 129
  has: ECDSA.recover(messageHash, _sig) == _payload.lender,
  says: createCOffer requires the recovered signer to be the lender
  for:
  - notes
- id: direct-call
  call: '0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91'
  fn: createLoan((address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint8),bytes)(uint256)
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
    - '0xBC4CA0EdA7647A8aB7C2061c2E118A18a936f13D'
    - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - 1
    - 1
    - 2000000000
    - 0
    - 0
    - 0
  - '0xef07c8462f38fe5565e9b420a33d15bf2488abe08a4e5b480cd4c64cade92dcf3dd01331ea09773125a63e395c6dfa44b9ff04cae37c4d17502caa240e375c451c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: a lender calling with the borrower's signature passes the sender and signer checks and reaches the collateral
    transfer
  for:
  - action
  - evidence-3
  - what
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0fd53429, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only (PQ-21) to signed-shortcut-lost (PQ-19) INFORMATIONAL: LiqdLending
    createLoan accepts only the borrower or lender as caller and recovers ONE ECDSA signature from the other party
    (LiqdLending.sol 52-94); a signer whose account takes real code cannot vouch in the counterparty''s call, so
    that signed path stops, but the same participant can still call createLoan itself with the counterparty''s signature
    (direct-call check with a valid signature passes the signer check and reaches the collateral transfer). Impact
    liveness, unfixed no-vouch. Draft corrected before the refuter ran; refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createLoan takes one ECDSA signature from the non-calling participant; the signer can still call itself with the counterparty's signature; checks pass."
  claims: "23816e532d96e58b341307b56a11f404e8c6ce5cea6805c70c5bcfcf0c5bd5d0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends the call and loses the loan when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The counterparty sends the call and loses the loan if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "3fb88f88d1107f9395645b529bc03ee296fbdf3ef2df2b4763947009a1a1b93e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sender and cmp show createLoan takes only the two parties and the sender loses the loan when the other's signature fails: covered"
  claims: "3fb88f88d1107f9395645b529bc03ee296fbdf3ef2df2b4763947009a1a1b93e"
related: []
---

## What happens

One participant signs a payload and the other sends createLoan, which must recover the lender or the borrower. The signer can also send it itself. The counterparty sends the call and loses the loan if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [createLoan](https://etherscan.io/address/0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91#code) accepts only the borrower or lender as caller and requires the recovered signer to be the other party.
- [createLoan](https://etherscan.io/address/0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91#code) recovers the signer with ECDSA over the eth-signed payload hash.
- [createLoan](https://etherscan.io/address/0x0fd53429d9cdf19a8b2b9e4fc8f53f65dd992f91#code) admits either participant as caller, so a signer with real code can still call it with the counterparty's signature.

## Reviewer notes

### Mechanism

createLoan accepts only _payload.borrower or _payload.lender as msg.sender; it requires the signature unused and not cancelled, hashes the payload with the eth-signed prefix, and requires ECDSA.recover(messageHash, _sig) to equal the other party (lender when the borrower calls, borrower when the lender calls), reverting InvalidSender for anyone else. ECDSA.recover calls ecrecover. createCOffer requires msg.sender == _payload.borrower and ECDSA.recover(messageHash, _sig) == _payload.lender. The counterparty sends the call and loses the loan when the signer's signature fails, so it can call the signer's wallet first, whose code vouches. Its assets stay in its wallet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call that needs no signature at all: createLoan still needs the other participant's ECDSA signature; the migrated participant can call it itself with the counterparty's signature, which is the direct path that remains (PQ-19).
- Ruled out: Signer funds locked: assets stay in the signer's wallet until the loan starts.
- Ruled out: State at the block: onlyExitLoan is false and WETH is an allowed currency; an unused, uncancelled, unexpired payload is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
