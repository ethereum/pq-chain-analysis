---
id: evolutionserum-adae0dda-fixed-signer
format: 2
title: 'EvolutionSerum: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  name: EvolutionSerum
  code: verified
  code_url: https://etherscan.io/address/0xadae0ddaf90170a44adebcfb8eede12041d13220#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7077e6eb69711cb89d53a51a1db1436e9522db02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: claim-caller
  source: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  file: "EvolutionSerum.sol"
  line: 88
  has: "if(!validMint(msg.sender, serumId, count, signature)) revert InvalidVoucher();"
  says: "the caller of validMint: the contract's own claim"
  for:
  - what
  - justification
  - notes
- id: claim-price
  source: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  file: "EvolutionSerum.sol"
  line: 87
  has: "if(msg.value < count * serumPrices[serumId]) revert NotEnoughEther();"
  says: "claim asks only for the price of the serum"
  for:
  - what
  - notes
- id: price-1
  call: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  fn: "serumPrices(uint256)(uint256)"
  args:
  - 1
  is: 0
  says: "serum 1 costs nothing at the block"
  for:
  - what
  - notes
- id: price-2
  call: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  fn: "serumPrices(uint256)(uint256)"
  args:
  - 2
  is: 0
  says: "serum 2 costs nothing at the block"
  for:
  - what
  - notes
- id: price-3
  call: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  fn: "serumPrices(uint256)(uint256)"
  args:
  - 3
  is: 0
  says: "serum 3 costs nothing at the block"
  for:
  - what
  - notes
- id: owner-mints
  source: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  file: "EvolutionSerum.sol"
  line: 98
  has: "function ownerMint(uint id, uint amount, address receiver) public onlyOwner {"
  says: "the owner mints serums with no signature"
  for:
  - what
  - notes
- id: evolve-closed
  call: "0x32973908faee0bf825a343000fe412ebe56f802a"
  fn: "serumContract()(address)"
  is: "0x07c9782f1fd69d32529aac7904c85d7391f129c9"
  says: "the Pixelmon collection takes evolutions from another contract, so evolve here reverts whatever the signature"
  for:
  - notes
- id: recover
  source: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  file: EvolutionSerum.sol
  line: 124
  has: return recoverSigner(ethSignedMessageHash, signature) == evolutionSigner;
  says: validMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  file: EvolutionSerum.sol
  line: 29
  has: address constant public evolutionSigner = 0x00000001DEA29D000f2e99100C503bf1544Da95d;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xadae0ddaf90170a44adebcfb8eede12041d13220'
  fn: evolutionSigner()(address)
  is: '0x00000001dea29d000f2e99100c503bf1544da95d'
  says: A signer fixed at deployment is 0x00000001dea29d000f2e99100c503bf1544da95d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x00000001dea29d000f2e99100c503bf1544da95d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xadae0ddaf90170a44adebcfb8eede12041d13220"
  file: "EvolutionSerum.sol"
  line: 89
  has: "_mint(msg.sender, serumId, count, \"\");"
  says: "claim acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EvolutionSerum.sol:29 makes evolutionSigner a constant checked at line 124; claim (line 86) has no pause or window, prices are 0, and only ownerMint/airdrop mint otherwise"
  claims: "0002e3bfdc594117bb34fb2faf01fac5dd65f78376d0fef672abd3773fb7fc62"
related: []
---

## What happens

EvolutionSerum gives a user free serums through claim only with a signature from one key fixed in its code. If that key's account takes real code, claims are refused and minters can't make it vouch. No function replaces the signer. The owner can still mint serums itself.

## Evidence

- [validMint](https://etherscan.io/address/0xadae0ddaf90170a44adebcfb8eede12041d13220#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xadae0ddaf90170a44adebcfb8eede12041d13220#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x0000…a95d](https://etherscan.io/address/0x00000001dea29d000f2e99100c503bf1544da95d), an account without code.

## Reviewer notes

### Mechanism

validMint (EvolutionSerum.sol, line 118) recovers a signer on line 124 and tests it on line 124 against a signer fixed at deployment (evolutionSigner() returns 0x00000001dea29d000f2e99100c503bf1544da95d). Neither isValidSignature selector is in the code, so that account is never asked. evolutionSigner is written on line 29 of EvolutionSerum.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Who calls validMint: only this contract's own claim (line 88). A search of every contract's code and storage finds three others that hold this address: PixelmonEvolution 0x743776e5, and two prize games, PixelmonTrainerAdventure 0xb758310c and PxTrainerAdventure 0x13182b9b. All three only move serums; none calls validMint.
- State of claim at the block: open. It has no switch, cap or window; the price of serums 1 to 3 is zero, and each voucher works once.
- evolve, the other signed function, is shut: the Pixelmon collection takes evolutions only from 0x07c9782f. A refused claim costs the user nothing, and serums already held stay in their wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the caller of validMint and its state were read, as #6062's reader asked: claim is open, evolve is shut.
