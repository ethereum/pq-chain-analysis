---
id: blend-29469395-order-sig-ecdsa-only
format: 2
title: Blur Blend accepts ECDSA-only lender offers a quantum attacker could forge
status: confirmed
severity: HIGH
justification: Forged lender offers borrow lender ETH; the contract cannot be upgraded, so Blur must redeploy or
  lenders withdraw.
category: quantum-exposure
pattern: PQ-1
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x29469395eaf6f95920e59f858042f0e28d98a20b'
  name: Blend
  project: blur
  code: verified
  code_url: https://etherscan.io/address/0xb258ca5559b11cd702f363796522b04d7722ea56#code
  proxy_of: '0xb258ca5559b11cd702f363796522b04d7722ea56'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfa9fb502534761dbddacf5b7e2aa84684815f1bb'
value:
  usd: 7419254
  whose: users
  basis: escrow
activity:
  txs_90d: 18828
impact: funds-loss
action: Deploy a new lending contract that verifies offers through the signer's account code (ERC-1271 or ERC-7913).
evidence_level: executed
checks:
- id: c1
  source: '0xb258ca5559b11cd702f363796522b04d7722ea56'
  file: contracts/blend/lib/Signatures.sol
  line: 282
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: The signer is recovered with ecrecover.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: v-call
  source: '0xb258ca5559b11cd702f363796522b04d7722ea56'
  file: contracts/blend/lib/Signatures.sol
  has: _verify(lender, hashToSign, v, r, s);
  line: 247
  says: The lender's signature is verified for the offer.
  for:
  - justification
  - what
  - whose
- id: v-oracle
  source: '0xb258ca5559b11cd702f363796522b04d7722ea56'
  file: contracts/blend/lib/Signatures.sol
  has: if (oracle != address(0)) {
  line: 250
  says: The oracle check is optional.
  for:
  - evidence-2
  - what
- id: v-cmp
  source: '0xb258ca5559b11cd702f363796522b04d7722ea56'
  file: contracts/blend/lib/Signatures.sol
  has: if (recoveredSigner == address(0) || signer != recoveredSigner) {
  line: 283
  says: The recovered address must equal the signer.
  for:
  - evidence-1
- {"id": "pull", "source": "0xb258ca5559b11cd702f363796522b04d7722ea56", "file": "contracts/blend/Blend.sol", "line": 80, "has": "_POOL.transferFrom(offer.lender, msg.sender, loanAmount);", "says": "a loan moves the lender's Blur Pool balance to the borrower", "for": ["what", "evidence-3"]}
- {"id": "pool", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0000000000a39bb272e79075ade125fd351887ac"], "is": 4757890367978614686479, "says": "Blur Pool holds 4,757 ETH of its depositors", "for": ["evidence-3", "whose", "notes"]}
- {"id": "owner", "call": "0x29469395eaf6f95920e59f858042f0e28d98a20b", "fn": "owner()(address)", "is": "0xfa9fb502534761dbddacf5b7e2aa84684815f1bb", "says": "the owner, which alone can upgrade Blend, is this Safe", "for": ["justification", "notes"]}
- {"id": "safe-owners", "call": "0xfa9fb502534761dbddacf5b7e2aa84684815f1bb", "fn": "getOwners()(address[])", "is": ["0xdd134e3fe548b2417adf1c9a0fa90a76f8d1e8a5", "0x000000000000000000000000000000000000dead", "0x06eab15f3c1470f9d5e6b33594846a45570b6eb8", "0xffd07ea07e51b7b14ef294210d97c6785caa8b45", "0xe0d11449349d73f4d92206b4146528ec617b613f"], "says": "one of the five signers of that Safe is the dead address", "for": ["justification", "notes"]}
- {"id": "safe-threshold", "call": "0xfa9fb502534761dbddacf5b7e2aa84684815f1bb", "fn": "getThreshold()(uint256)", "is": 5, "says": "the Safe needs all five signatures, so it can no longer act", "for": ["justification", "notes"]}
- {"id": "safe-modules", "call": "0xfa9fb502534761dbddacf5b7e2aa84684815f1bb", "fn": "getModulesPaginated(address,uint256)(address[],address)", "args": ["0x0000000000000000000000000000000000000001", 10], "is": [[], "0x0000000000000000000000000000000000000001"], "says": "the Safe has no module that could act without them", "for": ["notes"]}
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review01)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
- study: eip-8151-impact
  who: Claude (the study family's recovery functions read, a real transaction replayed four ways; not reviewed by
    a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-1
reviews:
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: The lender's signature is verified for the offer., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "8fdc170660672ad42b4c5c997451c1f50ff0986ed7b35d453fb0bab1e7bd9ab7"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Blend's borrow moves a lender's Blur Pool balance on an ecrecover-only offer; the pool holds 4,757.89 ETH ($7,419,254 at the block), and the owner Safe needs all five signers including 0xdead and has no modules, so HIGH stands."
  claims: "57362705c434a06874aaaf9e0e4de1ea17fdc256f53c4b9f3731edcb9d684542"
related: []
---

## What happens

Blend lends a lender's Blur Pool ETH against NFTs when the lender's signed offer passes ecrecover. A quantum attacker with a lender's key signs an offer naming no oracle, skipping the co-signature, and borrows that ETH.

## Evidence

- [_verify](https://etherscan.io/address/0xb258ca5559b11cd702f363796522b04d7722ea56#code) accepts a signature when ecrecover returns the lender address, with no contract-account check.
- [_verifyOfferAuthorization](https://etherscan.io/address/0xb258ca5559b11cd702f363796522b04d7722ea56#code) checks the oracle signature only if the offer's oracle field is nonzero.
- [Blur Pool](https://etherscan.io/address/0x0000000000a39bb272e79075ade125fd351887ac) holds 4,757 ETH, and Blend can move any depositor's balance in it on such an offer.

## Reviewer notes

### Mechanism

borrow -> _borrow -> _takeLoanOffer -> OfferController._validateOffer (line 30) -> Signatures._verifyOfferAuthorization(offerHash, lender, oracle, signature). Line 247 calls _verify(lender, ...), which at lines 282-283 runs ecrecover(digest, v, r, s) and compares it to the lender. There is no ERC-1271 path. The oracle check at lines 250-267 runs only if oracle != address(0). The oracle is part of the lender-signed offer (line 186), so a forged offer sets it to zero. The forged offer also names the attacker's collection. borrow then pulls loanAmount from offer.lender on Blur Pool. The upgrade paths (upgradeTo, transferOwnership) are owner-gated, and the owner Safe can no longer sign: it needs all five of its signers, one of which is 0x...dEaD, and it has no module (safe-owners, safe-threshold, safe-modules).

### Checks

- Header facts: this address alone, at block 26,700,000. Value, basis escrow: the 4,757.89 ETH in Blur Pool, $7,419,254.
- Executed on a fork of block 26,700,000 with a test key: an offer naming no oracle moved a test depositor's whole 100 ETH pool balance to a borrower who posted a worthless token, and the borrower withdrew it. The same offer signed by another key was refused. The depositor's account ran code by then, so moving an account to code does not stop it; withdrawing from the pool does.
- Ruled out: Blend's own token holdings are not the exposure; lender deposits in Blur Pool are.
- BlurExchangeV2 0xb2ecfe4e can also move pool balances, but its signed path is closed: every trade needs an approved oracle, and the only one was revoked at block 26,401,100.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line where the lender's offer is verified (task #2225).
- 2026-12-26: value moved from $1,248 held by Blend to what the pool behind it holds (`escrow`), read at block 26,700,000; the borrow executed on a fork; the owner Safe's signers checked.
