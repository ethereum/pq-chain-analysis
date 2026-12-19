---
id: orchidlottery1-6db8381b-rotate-signer-before-migrating
format: 2
title: Orchid lottery tickets stop paying once their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the funder can already withdraw the balance without warning.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  name: OrchidLottery1
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5609
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Have funders move deposits to a new signer key before the old signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  line: 298
  has: address signer = ecrecover(digest, uint8((ticket.packed1 & 1) + 27), ticket.r, ticket.s);
  says: claim_ recovers the ticket's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: key
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  line: 301
  has: bytes32 key = keccak256(abi.encodePacked(token, funder, signer));
  says: the deposit that pays is the one under the funder and the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: skip
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  lines:
  - 317
  - 321
  has: amount = uint128(cache);
  says: an empty account pays 0 without reverting
  for:
  - what
- id: funder
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  line: 92
  has: edit_(msg.sender, IERC20(0), msg.value, signer, adjust, warn, retrieve);
  says: the funder manages its deposit by calling directly, with any signer it names
  for:
  - action
  - justification
  - whose
- id: retrieve
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  lines:
  - 161
  - 164
  has: require(retrieve <= amount);
  says: the funder withdraws the unescrowed amount with no unlock check
  for:
  - evidence-2
  - justification
- id: unlock
  source: '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  file: mnt/lot-ethereum/lottery1.sol
  lines:
  - 133
  - 134
  has: require(unlock - 1 < block.timestamp);
  says: only taking escrow back waits for the warned unlock time
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82'
  is: '3108312173815487822'
  says: the contract holds 3.1 ETH of deposits
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-6db8381b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OrchidLottery1: tickets signed by the funder''s signer pay from the funder''s deposit, but the funder
    can withdraw that balance at any time without migrating (lines 161-164), so a recipient never holds a claim
    the signer cannot take back: not PQ-15 (taken-back). Moved to rotate-signer-before-migrating, INFORMATIONAL:
    a funder''s signer key that takes real code stops its tickets paying. Refuter agreed with no objection.'
related: []
---

## What happens

Orchid's lottery pays a recipient for a winning ticket out of the funder's deposit kept under the key that signed it. If that signer's account takes real code, its tickets pay nothing; an EIP-7702 delegation keeps working. The contract held 3.1 ETH at the block.

## Evidence

- [claim_](https://etherscan.io/address/0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82#code) recovers the ticket's signer with ecrecover and looks up the deposit of that funder and signer.
- [edit_](https://etherscan.io/address/0x6db8381b2b41b74e17f5d4eb82e8d5b04dda0a82#code) lets the funder withdraw the unescrowed balance with no warning; only the escrow waits for the unlock time.

## Reviewer notes

### Mechanism

claim (lines 329-354) runs claim_ for each ticket. claim_ (284-327) builds the ticket digest, recovers the signer with ecrecover (line 298), and reads the account keyed by token, funder and recovered signer (lines 300-302). A ticket whose signer no longer recovers points at an empty account and pays 0 (lines 314-326); nothing reverts. The deposit is keyed by msg.sender as funder in edit (lines 62-70, 91-98, 100-102), so the funder keeps full control without any signature: retrieve takes the unescrowed amount at any time (lines 161-164), and only the escrow waits for warn plus the delay (lines 133-134). A funder can therefore fund a new signer at any time, and the recipient's unclaimed tickets were never protected against the funder withdrawing the balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked (voided-by-migration): the funder can already empty the balance that pays tickets without migrating (retrieve, lines 161-164), so a migrating signer takes nothing more from the recipient; only the escrow burn on overdraw (lines 319-321) is avoided, and that never went to the recipient.
- Ruled out: an ERC-1271 path for a signer with code: claim_ has none (lines 284-327).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
