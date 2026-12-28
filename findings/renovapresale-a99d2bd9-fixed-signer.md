---
id: renovapresale-a99d2bd9-fixed-signer
format: 2
title: "Renova presale buyers can't claim tokens once its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Buyers who paid ETH would never get their tokens: a claim needs the key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  name: RenovaPresale
  code: verified
  code_url: https://etherscan.io/address/0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd1d3e41bf6a2841dd17f3db568e4521628187fce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Send the tokens to every buyer who hasn't claimed before the signing key takes real code."
evidence_level: source
checks:
- id: recover
  source: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  file: RenovaPresale.sol
  line: 4175
  has: address recovered = ECDSA.recover(digest, signature);
  says: claimWithSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  file: RenovaPresale.sol
  line: 4176
  has: require(recovered == voucherSigner, "bad signer");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  file: RenovaPresale.sol
  line: 4031
  has: voucherSigner = _voucherSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  fn: voucherSigner()(address)
  is: '0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42'
  says: A signer fixed at deployment is 0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  file: 'RenovaPresale.sol'
  line: 4161
  has: 'require(isClaimEnabled, "claim disabled");'
  says: 'claimWithSig reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  fn: 'isClaimEnabled()(bool)'
  is: false
  says: 'isClaimEnabled at the block: claimWithSig is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  file: 'RenovaPresale.sol'
  lines: [4047, 4050]
  has: 'function enableClaim() external onlyOwner { require(isHub, "hub only"); require(!isPresaleActive, "presale active"); isClaimEnabled = true;'
  says: 'the owner can turn it on with enableClaim'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae'
  fn: 'owner()(address)'
  is: '0xd1d3e41bf6a2841dd17f3db568e4521628187fce'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae"
  file: "RenovaPresale.sol"
  line: 4179
  has: "require(msg.sender == beneficiary, \"not beneficiary\");"
  says: "claimWithSig acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae"
  file: "RenovaPresale.sol"
  lines: [4073, 4075]
  has: "function rescueERC20(IERC20 token, address to, uint256 amount) external onlyOwner {"
  says: "the owner can pay any amount of a token to a buyer"
  for:
  - what
  - notes
- id: pays-in
  source: "0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae"
  file: "RenovaPresale.sol"
  lines: [4103, 4122]
  has: "rawAmount: msg.value,"
  says: "a buyer's ETH stays in the contract, which only records the purchase"
  for: [what, justification, notes]
- id: only-claim
  source: "0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae"
  file: "RenovaPresale.sol"
  line: 4182
  has: "rvaToken.safeTransfer(msg.sender, amount);"
  says: "the tokens go out in the signed claim, after the signature check"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSig is shut at the block (isClaimEnabled() read; RenovaPresale.sol:4161); the owner can reopen it with enableClaim (line 4047); recovery against the signer, no 1271 selector."
  claims: "1c33bc312d851808e420d85de83da41aed553eb7b5e622c507b4f0117e4ec3ce"
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithSig ECDSA == voucherSigner set at deployment; no ERC-1271; isClaimEnabled false but owner can enableClaim; buyers' ETH stays."
  claims: "95b2bbca3c6865e293ac649bb72de4732ad025f6261503cfff41e934cf99ef63"
related: []
---

## What happens

Buyers pay ETH into this presale and get their tokens only by a claim that one fixed key signed with ECDSA. If its account takes real code, every claim reverts, nothing replaces the key, and buyers have no refund. Claims are off at the block; the owner can turn them on.

## Evidence

- [claimWithSig](https://etherscan.io/address/0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block isClaimEnabled is off; the owner can turn it on with [enableClaim](https://etherscan.io/address/0xa99d2bd932a6c7a1ed1abe4be55191d799c969ae#code).
- The signer at the block is [0xa6f2…ab42](https://etherscan.io/address/0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42), an account without code.

## Reviewer notes

### Mechanism

claimWithSig (RenovaPresale.sol, line 4153) recovers a signer on line 4175 and tests it on line 4176 against a signer fixed at deployment (voucherSigner() returns 0xa6f2ad1e2dea8bfb7755496e7039740a18cfab42). Neither isValidSignature selector is in the code, so that account is never asked. voucherSigner is written on line 4031 of RenovaPresale.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Money behind the signature: buyWithNative takes the buyer's ETH, and claimWithSig is the only function that sends a buyer tokens. The owner's rescueERC20 and rescueNative send any amount where the owner chooses, which buyers can't count on. No setter for voucherSigner, no proxy: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isClaimEnabled() is false at the block, so claimWithSig reverts (line 4161). The owner, an account without code that has sent transactions, can turn it on with enableClaim (line 4047); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: buyers pay before they get the signature, nothing replaces the key, and an owner who may sweep the money is no way out for them (the census on #6055).
