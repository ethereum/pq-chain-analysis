---
id: woreprivatesale-e617f172-fixed-signer
format: 2
title: 'WORE private sale refuses every buyer if its fixed signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers are refused and cannot make it vouch; no function replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  name: WOREPrivateSale
  code: verified
  code_url: https://etherscan.io/address/0xe617f1722955706bc487257439d9d61fd3a991a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 28873
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Finish the sale, or sign the passes still needed, before the signer takes real code; an EIP-7702 delegation keeps working.'
evidence_level: source
checks:
- id: chk
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: WOREPrivateSale.sol
  line: 430
  has: require(_checkHash(_hash, _signature, SIGNER)
  says: buy requires SIGNER's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: WOREPrivateSale.sol
  line: 402
  has: return _hash.recover(_signature) == _account;
  says: the recovered address is compared directly
  for:
  - notes
- id: set
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: WOREPrivateSale.sol
  line: 350
  has: SIGNER = _signer;
  says: SIGNER is set in the constructor
  for:
  - justification
  - what
- id: min
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: WOREPrivateSale.sol
  line: 455
  has: require(SUPPLY >= 100, "The minimum supply to withdraw is 100.");
  says: withdraw needs at least 100 sold
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: proj
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: WOREPrivateSale.sol
  line: 463
  has: payable(projectAddress).call
  says: withdraw pays the project and its partners
  for:
  - whose
- id: slot
  storage: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  slot: '0x9'
  is: '0x00000000000000000000000082944af784309dd9ca1963e348bf625e34242f98'
  says: SIGNER at the block
  for:
  - action
  - justification
  - what
- id: scode
  code: '0x82944af784309dd9ca1963e348bf625e34242f98'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: supply
  call: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  fn: totalSupply()(uint256)
  is: '32'
  says: 32 sold at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe617f1722955706bc487257439d9d61fd3a991a4'
  is: '16000000000000000000'
  says: the sale holds 16 ETH
  for:
  - what
- id: buy-open
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: 'WOREPrivateSale.sol'
  line: 425
  has: 'function buy(uint256 _purchaseAmount, bytes32 _hash, bytes memory _signature) public payable {'
  says: 'buy is public: anyone holding a pass can call it'
  for:
  - justification
  - notes
  - what
- id: pass-hash
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: 'WOREPrivateSale.sol'
  line: 412
  has: 'keccak256(abi.encodePacked(address(this), msg.sender))'
  says: the pass the signer signs covers only this contract and the buyer's address
  for:
  - justification
  - notes
  - what
- id: withdraw-admin
  source: '0xe617f1722955706bc487257439d9d61fd3a991a4'
  file: 'WOREPrivateSale.sol'
  line: 454
  has: 'function withdraw() public payable onlyAdmin {'
  says: withdraw is open to the stored admins
  for:
  - notes
- id: "limit"
  source: "0xe617f1722955706bc487257439d9d61fd3a991a4"
  file: "WOREPrivateSale.sol"
  line: 427
  has: "require(_purchaseAmount + PURCHASED[msg.sender] <= MAX_PURCHASE, \"Maximum amount exceded per wallet\");"
  says: "a wallet may buy a limited number, and no other rule looks at who buys"
  for:
  - what
  - notes
- id: "limit-now"
  call: "0xe617f1722955706bc487257439d9d61fd3a991a4"
  fn: "MAX_PURCHASE()(uint256)"
  is: 3
  says: "the limit is three per wallet"
  for:
  - notes
- id: "price"
  call: "0xe617f1722955706bc487257439d9d61fd3a991a4"
  fn: "PRICE()(uint256)"
  is: 500000000000000000
  says: "each costs 0.5 ETH"
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e617f172, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WorePrivateSale: an immutable signer gates every buy; withdraw needs 100 sold (32 are) and no
    signature, and there is no other exit, so if the signer''s account takes real code sales freeze below the threshold
    and the 16 ETH (the operator''s) locks for good: funds-locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only the operator's sale proceeds are at stake, as buyers hold nothing until they buy. The pass covers this contract and the buyer only (line 412, check pass-hash) and buy is public (line 425, check buy-open), so the operator signs passes for its own accounts and buys from them, its signer's wallet vouching in that transaction, until SUPPLY reaches 100 and an admin withdraws (lines 454-455, checks withdraw-admin, min)."
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes: SIGNER is set only in the constructor and recovered at buy (430, 402); buy is public (425) and the pass covers only this contract and the buyer (412), so the operator can sign passes for its own accounts; withdraw is admin-only and needs SUPPLY >= 100 (454-455). Only the operator's sale proceeds are at stake, and the operator can act and vouch in its own transactions, so the card is covered by the amended text, as its fixed: note says."
  claims: "67178b8495bbde47dcb217c0ad65954cf8af2e70a18770ddec6bd86ca2d62c54"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the purchase; SIGNER is set only in the constructor, and withdraw needs 100 sold, so the ETH locks too; they cannot make the key vouch"
  claims: "a3cbf2e774b93dc84e999fd8d9f6be542fb2a385955559fe1af71ab57099e23c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run: SIGNER is set once; buyers send its pass and are refused if it takes code: third-party. The project can buy the 68 left from its own accounts, so the 16 ETH is not lost: liveness."
  claims: "6d6fc35aac4291569b892cae52b3245511d6d28631ffae3fb394999b9f5973fd"
related: []
---

## What happens

Each purchase needs a signature from a signer fixed at deployment. If its account takes real code, buyers are refused and can't make it vouch. The 16 ETH raised leaves only once 100 are sold, and 32 are. The project can get there: it can buy the rest from accounts its signer's wallet vouches for.

## Evidence

- [buy and withdraw](https://etherscan.io/address/0xe617f1722955706bc487257439d9d61fd3a991a4#code): buy requires the signer's signature; withdraw requires 100 sold.

## Reviewer notes

### Mechanism

buy (WOREPrivateSale.sol 425-436) calls _checkHash (397-403), which requires the ECDSA-recovered signer of keccak(this, msg.sender) to equal SIGNER (430). SIGNER is set only in the constructor (350); no function writes it and the contract is not upgradeable. withdraw (454-466) is admin-only and requires SUPPLY >= 100 (455); it is the only function that sends ETH. At the block SUPPLY is 32 and the contract holds 16 ETH, so withdraw cannot run until 68 more are sold, and only signed purchases raise SUPPLY. The signer account has no code and nonce 0. Amended text: buyers send the key's signature and lose their purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The project's 16 ETH locks with the sale; nothing shows that its admin holds the signer's key. The project can end the sale itself: 23 accounts of its own, at most three each, buy the 68 left for 34 ETH. The signer signs their passes before it migrates, or its wallet vouches for them in transactions it sends. withdraw then pays out 50 ETH, the 34 included, to the project's three addresses. So the 16 ETH is not lost for good, and what is lost is a buyer's purchase.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkHash compares the recovered address directly (402).
- Ruled out: another ETH exit or refund: withdraw is the only function that sends ETH (454-466).
- Ruled out: a way to replace SIGNER: written only in the constructor (350).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: impact set to liveness (was funds-locked): the project can buy the rest itself, as the lead asked on #4914 (#4927).
