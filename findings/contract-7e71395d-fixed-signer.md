---
id: contract-7e71395d-fixed-signer
format: 2
title: Demonix allowlist mint signer is fixed and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  label: 'deployed by Demonix: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f5e27d32e357c174a9180bc74a69dc84b6aaaaa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Whoever holds signer 0x4294…1329 keeps its account free of real code while allowlist mints are wanted, or
  the team deploys a new contract.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  has: 7342945b71838b41cd8c1a2de01f7f4f68012c1329
  says: the signer address is pushed as a constant from the code (PUSH20), not read from storage
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-gas
  bytecode: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 that forwards all remaining gas
  for:
  - justification
  - what
- id: sel-wl
  selector: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  fn: whitelistMint(bytes)
  says: the code has a whitelistMint(bytes) function
  for:
  - what
- id: no-1271
  bytecode: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: path-open
  call: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  fn: whitelistMint(bytes)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: account is not whitelisted
  says: at the block an allowlist mint reaches the signer comparison and a wrong signer is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x42945b71838b41cd8c1a2de01f7f4f68012c1329'
  is: empty
  says: 'the fixed signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x42945b71838b41cd8c1a2de01f7f4f68012c1329'
  is: 0
  says: the fixed signer has sent no transaction
  for:
  - evidence-2
- id: supply
  call: '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  call: "0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3"
  data: "0x37bc4c0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "ECDSA: invalid signature"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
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
- who: r-7e71395d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though the code settles it; it should say: keep the signer 0x4294…1329 free of
    real code (an EIP-7702 delegation still works) while allowlist mints are wanted, or deploy a new contract, since
    no function replaces it (the card was edited after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Demonix NFT: whitelistMint accepts only ECDSA signatures recovered (all gas) to the
    constant 0x4294...1329 (no code, nonce 0), no setter, no ERC-1271; 0 of 6,666 minted, path open. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (a migration notice). The refuter objected that the action was empty; the reader filled
    it (the key holder keeps the signer free of real code, or the team redeploys) and dropped the two questions:
    who holds the key does not change the card, and the paid public mint is a different act (the refuter notes it
    costs 0.00666 ETH while the allowlist mint is free). Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Demonix NFT: whitelistMint accepts only ECDSA signatures recovered (all gas) to the constant 0x4294...1329 (no code, nonce 0), no setter, no ERC-1271; 0 of 6,666 minted, path open. Re-ra..."
  claims: "b66dde640596ddc63971b5739b823ffe734c2110aa517fad19e284d442b453ee"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-ran ok; the allowlist mint needs a signer constant in the code, nothing minted, no ETH held; allowlisted buyers cannot make it vouch."
  claims: "91c813288b71315c6fef885e759a805b6ea8c8662e16fc5c8149b657ac205961"
related: []
---

## What happens

Demonix's whitelistMint mints only with an ECDSA signature from one signer address written into the code. No function can change that signer. If its account takes real code, allowlist mints fail. Allowlisted buyers cannot make it vouch. Nothing has been minted yet and the contract holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x7e71395d2e29ce1e5284bfba80656dee62bfaaa3#code) holds the signer as a constant and refuses other signatures with "account is not whitelisted".
- The fixed signer is [0x4294…1329](https://etherscan.io/address/0x42945b71838b41cd8c1a2de01f7f4f68012c1329), an account without code that has sent no transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler. whitelistMint(bytes) (selector 0x37bc4c0b) checks the 6,666 cap, builds an EIP-712 digest that includes the caller (domain separator cached with address(this) and chain id), recovers it with OpenZeppelin ECDSA (staticcall to precompile 0x01 with all remaining gas, at 0x1d58-0x1d59), and at 0x098b-0x09b8 compares the result with the PUSH20 constant 0x42945b71838b41cd8c1a2de01f7f4f68012c1329, reverting with "account is not whitelisted" otherwise. It then marks the caller in hasUsedWhitelistAccount and mints. The signer is a code constant, not storage, so neither the owner nor any function can replace it, and the contract is not a proxy. Under EIP-8151 a signer account with real code recovers to nothing and every allowlist mint fails; the owner would have to deploy a new contract. A paid mint(uint256) at 0.00666 ETH per token is a second way to mint that needs no signature. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: totalSupply is 0 of a 6,666 cap and a call to whitelistMint at the block reaches the signature comparison (reverts with "account is not whitelisted"), so the path is open.
- Ruled out: a proxy or upgrade path: the tool found no delegatecall and no upgrade selector; the address is the contract itself, not an implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
