---
id: aic-operatives-0e64e843-rotate-signer-before-migrating
format: 2
title: 'AIC_Operatives: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Private minting is off and the sale cap is full. The owner can reopen it by changing both settings.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  name: AIC_Operatives
  code: verified
  code_url: https://etherscan.io/address/0x0e64e8432a259c52846acdaf4e529125e840160f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6398e2dbe98aaace3c9826aee6d168027bbc23e5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: AIC_Operatives.sol
  line: 2090
  has: return privateSigner == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: AIC_Operatives.sol
  line: 2168
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: privateSigner()(address)
  is: '0x7182e03391a6d7c1b7c9bed13ee501ab859b6449'
  says: The signer it keeps in storage is 0x7182e03391a6d7c1b7c9bed13ee501ab859b6449 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7182e03391a6d7c1b7c9bed13ee501ab859b6449'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: private-condition
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: 'AIC_Operatives.sol'
  line: 2104
  has: 'require(privateLive, "MINT_CLOSED");'
  says: privateMint, which checks the signature, runs only while the private mint is live
  for:
  - what
  - justification
  - notes
- id: private-flag
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: 'privateLive()(bool)'
  is: false
  says: The private mint is closed at the block, so signed mints revert
  for:
  - what
  - evidence-2
  - notes
- id: private-setter
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: 'AIC_Operatives.sol'
  lines:
  - 2144
  - 2145
  has: 'function togglePrivateStatus() external onlyOwner {'
  says: The owner can reopen the private mint
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: 'owner()(address)'
  is: '0x6398e2dbe98aaace3c9826aee6d168027bbc23e5'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: mint-cap
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: AIC_Operatives.sol
  lines: [2103, 2106]
  has: mintedCounter + tokenQuantity <= maxSaleSupply
  says: privateMint checks the sale cap before the signature
  for: [what, justification, notes]
- id: minted-count
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: mintedCounter()(uint256)
  is: 1076
  says: the sale minted 1076 tokens
  for: [what, justification, notes]
- id: sale-cap
  call: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  fn: maxSaleSupply()(uint256)
  is: 1076
  says: the sale cap is 1076 tokens
  for: [what, justification, notes]
- id: cap-setter
  source: '0x0e64e8432a259c52846acdaf4e529125e840160f'
  file: AIC_Operatives.sol
  lines: [2156, 2158]
  has: maxSaleSupply = newCount;
  says: the owner can raise the sale cap
  for: [what, evidence-2, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint, the only caller of matchAddresSigner, recovers with ECDSA against privateSigner and requires privateLive (line 2104), which is false; the owner can reopen it with togglePrivateStatus (line 2144). Every claim is backed."
  claims: "fd8dee9a9b2f068f62aca574cbc2266c32885e4f3f47dddfcacd8f4d2c56d01d"
- who: "parithosh:01a25a85-8c20, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenAI (GPT): The private mint is off and the sale cap is full; the same owner can toggle the flag and raise the cap."
  claims: "8a919a569123c28a625a541ff12a36706dabf92f74c387c92e33fd1f524dae0c"
related: []
---

## What happens

AIC_Operatives has turned off private minting and reached its sale cap. The owner can enable private minting and raise the cap. If the stored signer moves to real code, those mints cannot verify its signature. EIP-7702 delegations still work.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x0e64e8432a259c52846acdaf4e529125e840160f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- The [owner-only setters](https://etherscan.io/address/0x0e64e8432a259c52846acdaf4e529125e840160f#code) can change the signer, enable private minting and raise the sale cap.
- The signer at the block is [0x7182…6449](https://etherscan.io/address/0x7182e03391a6d7c1b7c9bed13ee501ab859b6449), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (AIC_Operatives.sol, line 2088) recovers a signer on line 2090 and tests it on line 2090 against the signer it keeps in storage (privateSigner() returns 0x7182e03391a6d7c1b7c9bed13ee501ab859b6449). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AIC_Operatives.sol, line 2168) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- privateLive() is false and mintedCounter() equals maxSaleSupply(), 1076. privateMint checks both before the signature. The owner can enable the mint with togglePrivateStatus and raise the cap with setMax.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
