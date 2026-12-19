---
id: alchemist-398e47ea-rotate-signer-before-migrating
format: 2
title: 'Alchemist: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed presale is sold out. If the owner raises the cap, a signer with real code blocks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  name: Alchemist
  code: verified
  code_url: https://etherscan.io/address/0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b208a7b07a75419c28a8b8510c2ce07c3b4be5b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  file: contracts/Alchemist.sol
  line: 100
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(abi.encodePacked(_msgSender())), signature_) == _signer;
  says: isInWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  file: contracts/Alchemist.sol
  line: 35
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9b208a7b07a75419c28a8b8510c2ce07c3b4be5b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-quantity
  source: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  file: contracts/Alchemist.sol
  lines: [71, 77]
  has: _buy(qty);
  says: The signed presale uses the shared purchase code
  for: [what, evidence-1, notes]
- id: presale-cap
  source: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  file: contracts/Alchemist.sol
  lines: [84, 89]
  has: qty + totalSupply <= maxSupply
  says: The purchase requires a positive quantity that fits under the cap
  for: [what, evidence-1, justification, notes]
- id: minted
  call: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  fn: totalSupply()(uint256)
  is: 888
  says: The contract has minted 888 tokens
  for: [what, evidence-1, justification, notes]
- id: cap
  call: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  fn: maxSupply()(uint256)
  is: 888
  says: The supply cap is 888
  for: [what, evidence-1, justification, notes]
- id: cap-setter
  source: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  file: contracts/Alchemist.sol
  lines: [51, 53]
  has: maxSupply = newSupply;
  says: The owner can raise the cap
  for: [what, evidence-2, justification, notes]
- id: owner
  call: '0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f'
  fn: owner()(address)
  is: '0x9b208a7b07a75419c28a8b8510c2ce07c3b4be5b'
  says: The owner is the account without code named in the signer-code check
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The presale shares the full 888-token cap, which the code-free owner can raise."
  claims: "2de99c3fbf56aa09be3e1535b177000f0f78efad3399507781f6b26716f25afe"
related: []
---

## What happens

Alchemist's signed presale is sold out. The owner can raise the cap. If the presale reopens, its stored signer's move to real code makes presale signatures fail. The owner can replace the signer first, and EIP-7702 delegations still work.

## Evidence

- [Presale purchases](https://etherscan.io/address/0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f#code) check the stored signer's ECDSA signature and the exhausted 888-token cap.
- The owner can [raise the cap and replace the signer](https://etherscan.io/address/0x398e47ea475f8ed0d7bfcfa91befdc0eb805fc6f#code).
- The address recovered in its latest signature check on record is [0x9b20…be5b](https://etherscan.io/address/0x9b208a7b07a75419c28a8b8510c2ce07c3b4be5b), an account without code.

## Reviewer notes

### Mechanism

isInWhitelist (contracts/Alchemist.sol, line 99) recovers a signer on line 100 and tests it on line 100 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Alchemist.sol, line 35) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed presale reaches the shared purchase limit (lines 76, 84–89): 888 minted and 888 allowed, so a positive purchase does not fit. The nonzero owner has no code and can raise the cap with setMaxSupply (51–53).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: recorded the sold-out presale and the owner's ability to raise the cap.
