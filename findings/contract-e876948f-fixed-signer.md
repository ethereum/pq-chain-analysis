---
id: contract-e876948f-fixed-signer
format: 2
title: NFT minting stops if its fixed signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  code: bytecode
  code_url: https://etherscan.io/address/0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa51d6dc77ea9fc82d8e347bffb07c6897cc17788'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the minting key's account free of real code while minting is wanted, or deploy a new contract with
  a replaceable signer.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  has: 60006001878787876040516000815260200160405260405161131b9493929190611c2b565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: key-compare
  bytecode: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  has: 734aea7b69abb482e34bdd1d8c7a6b8dca44f6577514
  says: the recovered address is compared with the constant key 0x4aea…5775 written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  fn: name()(string)
  is: MidAutumnGirls
  says: the token's name is MidAutumnGirls
  for:
  - what
- id: key-empty
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the key's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: key-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the key's account has sent no transaction
  for:
  - evidence-2
- id: no-proxy
  storage: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: payout-owner
  bytecode: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  has: 73a51d6dc77ea9fc82d8e347bffb07c6897cc1778861078583346122e7565b610e2356
  says: mint forwards the payment minus the fee to the constant 0xa51d…7788
  for:
  - whose
- id: payout-fee
  bytecode: '0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5'
  has: 73d17237307b93b104c50d6f83cf1e2db99f7a348a82610e2356
  says: mint forwards a fee to the constant 0xd172…348a
  for:
  - whose
- id: "who-sends"
  call: "0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5"
  data: "0x3f288cb800000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send mint: a plain one is stopped by the signature check, not by who it is"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e876948f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MidAutumnGirls NFT: the one mint path compares the ecrecover result (all gas) with
    the constant 0x4aea...5775 (no code, nonce 0), no setter, proxy or ERC-1271; open (max supply 2022, counter
    1); payments pass straight to two fixed addresses. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice).
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified MidAutumnGirls NFT: the one mint path compares the ecrecover result (all gas) with the constant 0x4aea...5775 (no code, nonce 0), no setter, proxy or ERC-1271; open (max supply 2022, cou..."
  claims: "7e0d4db861f376ded411a6f1afce65b42ea329f87ec4a7351adea2f0833dbf94"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "71e395e5ace1b19604da77c494838516f8aeaf179aa00a8643e53f5138fd8518"
related: []
---

## What happens

This MidAutumnGirls NFT contract mints only when a signature recovers to one key written into its code. If that key's account takes real code, the signature check fails and minting stops for good. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xe876948f6c88462a7a0f5eb99c9c7a5e316509d5#code) recovers the signer with ecrecover and compares it with the constant 0x4aea…5775.
- The [key's account](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

The payable mint function (selector 0x3f288cb8) checks the price and the supply cap, hashes its arguments, and recovers a signer through the ecrecover precompile with all remaining gas (bytecode at 0x12f7-0x132c). At 0x0679 it compares the recovered address with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 (PUSH20, EQ) and reverts with 'Not authorized to mint' otherwise. It then mints one token per URI and forwards 5% of the payment to the constant 0xd172…348a and the rest to the constant 0xa51d…7788 (also owner()), so the contract keeps no ETH. The key is a code constant; the code has no DELEGATECALL proxy path and no upgrade function, so it cannot be replaced. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas finding: the recovery forwards all remaining gas (GAS before STATICCALL), not a fixed amount.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector.
- Ruled out: upgradeability: the EIP-1967 implementation slot is empty and there is no upgradeTo function.
- Ruled out: a signature held by another party and checked later: the signature authorises a mint at the time of the call, so this is a notice, not a rated issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
