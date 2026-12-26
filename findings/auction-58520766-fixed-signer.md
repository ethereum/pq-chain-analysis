---
id: auction-58520766-fixed-signer
format: 2
title: 'A bidder''s ETH stays locked if the auction''s fixed signer takes real code'
status: confirmed
severity: CRITICAL
justification: 'If the fixed key''s account takes real code, the open bid''s ETH locks: only that key''s signature lets the bidder out.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x585207660179242b75559a0365acd54b6f877508'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x585207660179242b75559a0365acd54b6f877508#code
  copies: 1
  upgradeable: 'no'
  admin: '0x615deb963af37783964ede2bec40e025a21a00f0'
value:
  usd: 545
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Sign the cancellation or claim of the open bid before the signer''s account takes real code; no function replaces the key.'
evidence_level: source
checks:
- id: recover
  source: '0x585207660179242b75559a0365acd54b6f877508'
  file: contracts/auction.sol
  line: 451
  has: address _signer = ecrecover(_hash, _v, _r, _s);
  says: isSigned recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x585207660179242b75559a0365acd54b6f877508'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x585207660179242b75559a0365acd54b6f877508'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x585207660179242b75559a0365acd54b6f877508'
  file: contracts/auction.sol
  line: 452
  has: return _signer == hotwallet;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x585207660179242b75559a0365acd54b6f877508'
  file: contracts/auction.sol
  line: 424
  has: address constant hotwallet = address(0xF2054f0361EFB713047ab7bB748FCF049AbE3A55);
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf2054f0361efb713047ab7bb748fcf049abe3a55'
  is: delegation
  target: '0x00a109589193f935ed65c882619d18af6dbe3bbe'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x585207660179242b75559a0365acd54b6f877508"
  file: "contracts/auction.sol"
  lines: [492, 506]
  has: "(bool success,) = msg.sender.call{ value : bid.amount}(\"\");"
  says: "cancelBid is external and, once the signature passes, pays the sender the ETH it bid"
  for:
  - what
  - justification
  - notes
- id: "signed-over"
  source: "0x585207660179242b75559a0365acd54b6f877508"
  file: "contracts/auction.sol"
  line: 450
  has: "bytes32 _hash = keccak256(abi.encodePacked(_prefix, _bidID, _amount, msg.sender));"
  says: "the signature covers the sender, so the bidder submits it"
  for:
  - what
  - justification
  - notes
- id: "claim-pay"
  source: "0x585207660179242b75559a0365acd54b6f877508"
  file: "contracts/auction.sol"
  lines: [517, 525]
  has: "(bool success,) = msg.sender.call{value : bid.amount.sub(_f)}(\"\");"
  says: "claimBid pays the sender only behind the same signature"
  for:
  - what
  - notes
- id: "bid36-status"
  storage: "0x585207660179242b75559a0365acd54b6f877508"
  slot: "0x1d6259cceddee50e33c0ede37bb2e8136cec47688223681b2fb690d3fce7a3d9"
  is: "0x1"
  says: "bid 36 is Reserved at the block"
  for:
  - what
  - justification
  - notes
  - whose
- id: "bid36-amount"
  storage: "0x585207660179242b75559a0365acd54b6f877508"
  slot: "0x1d6259cceddee50e33c0ede37bb2e8136cec47688223681b2fb690d3fce7a3da"
  is: "0x4315c1d5f806e62"
  says: "bid 36 holds 0.302 ETH"
  for:
  - what
  - justification
  - notes
  - whose
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x585207660179242b75559a0365acd54b6f877508"]
  is: 302123931236593250
  says: "the contract holds exactly the ETH of bid 36"
  for:
  - what
  - notes
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bidder must send the key's signature and lose the 0.302 ETH of bid 36; hotwallet is a constant and only its signature opens cancelBid and claimBid; they cannot make the key vouch"
  claims: "a54b79cbd372e13a1d55437e0fd7bc33c4130d0182abf94ee843b702fd90d689"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "5e8962d9e9c09062abbcdc37811a86b4095758574cb7fcc5ff818b59532a3bfd"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and header facts re-ran ok, no other card covers this issue; the owner's only function is setFee, and the bidder's ETH stays locked: CRITICAL by R3/R4."
  claims: "5e8962d9e9c09062abbcdc37811a86b4095758574cb7fcc5ff818b59532a3bfd"
related: []
---

## What happens

This auction holds a bidder's ETH until a signature from one key fixed in the code lets the bidder cancel or claim the bid. If that key's account takes real code, the bidder's ETH stays locked, and the bidder cannot make the key vouch. All 0.30 ETH held is one bid, still open.

## Evidence

- [isSigned](https://etherscan.io/address/0x585207660179242b75559a0365acd54b6f877508#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x585207660179242b75559a0365acd54b6f877508#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xf205…3a55](https://etherscan.io/address/0xf2054f0361efb713047ab7bb748fcf049abe3a55), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

isSigned (contracts/auction.sol, line 442) recovers a signer on line 451 and tests it on line 452 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. hotwallet is written on line 424 of contracts/auction.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. The signer's account holds an EIP-7702 delegation to 0x00a109589193f935ed65c882619d18af6dbe3bbe. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: bidders send the key's signature and lose the ETH they bid when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Two bids were ever made: one was claimed, and bid 36, of 302,123,931,236,593,250 wei, is still Reserved and equals the whole balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: another exit for the ETH: only cancelBid and claimBid send ETH, both behind isSigned; the owner's only function is setFee, with Ownable's.
- Ruled out: a closed path: cancelBid and claimBid have no window or pause; bid 36 is Reserved at the block.
- Ruled out: PQ-15: the signature is checked in the call that uses it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
