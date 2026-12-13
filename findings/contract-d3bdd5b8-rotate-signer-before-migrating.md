---
id: contract-d3bdd5b8-rotate-signer-before-migrating
format: 2
title: Cian test vault's price signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Deposits stop once the price signer's account has real code; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03#code
  proxy_of: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe10ac8251e9d04cd6e54189f9cfd82c756aa4b54'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Set a new price signer with updatePriceSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  fn: name()(string)
  is: Cian Stable Hybrid Vault(Test)
  says: the proxy names itself Cian Stable Hybrid Vault (Test)
  for:
  - what
- id: recover
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ECDSA recovery precompile (address 1) by staticcall, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 5b9050600061311382846137c6565b9050846001600160a01b0316816001600160a01b031614612bd457
  says: the signature routine recovers the signer from the signature and continues only if it equals the expected
    signer, else reverts
  for:
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 455243323046616365743a20496e76616c6964207369676e6174757265
  says: 'the revert reason ''ERC20Facet: Invalid signature'' is in the code'
  for:
  - notes
- id: load
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 6127a26127576108a156
  says: the deposit path loads the stored price signer (routine 0x08a1) as the expected signer before the signature
    routine
  for:
  - evidence-1
  - justification
  - what
- id: ts
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 6130ab4260b4614369565b1015
  says: the price timestamp must be within 180 seconds of the block time
  for:
  - what
- id: signer
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  data: '0x006f4daa'
  is: '0x00000000000000000000000057771da62618a1146f8786775efd593298a12d57'
  says: the stored price signer at the block is 0x5777...2d57
  for:
  - what
- id: signer-code
  code: '0x57771da62618a1146f8786775efd593298a12d57'
  is: empty
  says: the price signer has no code at the block
  for:
  - what
- id: no1271
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: setter
  bytecode: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  has: 5b6119b7611c74565b806119c0611b68565b80546001600160a01b0319166001600160a01b03928316179055604051908216907fc8e268a3443d7823031f4ed6f704b06ce23eaddc8edc0ccd5d2a1da102aa64ae90600090a2
  says: updatePriceSigner checks the owner, writes the new signer into the price signer slot and emits PriceSignerSet(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49'
  fn: updatePriceSigner(address)
  says: the code exposes updatePriceSigner(address)
  for:
  - action
  - evidence-2
- id: set-call
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  data: '0xf665567d0000000000000000000000004444444444444444444444444444444444444444'
  from: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: 0x
  says: updatePriceSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  data: '0xf665567d0000000000000000000000004444444444444444444444444444444444444444'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x118cdaa70000000000000000000000003333333333333333333333333333333333333333'
  says: updatePriceSigner called by another address reverts with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - what
- id: owner
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the vault's owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: empty
  says: the owner is an account without code, a single key
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  min: 1815
  says: the owner key has sent at least 1,815 transactions
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  is: '1732304'
  says: the vault holds 1.73 USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
- id: supply
  call: '0xd3bdd5b82b4a75cb2081405c35b9ddd6875fdc03'
  fn: totalSupply()(uint256)
  is: '299527090225409337506'
  says: about 299.5 vault shares are outstanding
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d3bdd5b8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17), candidate (bytecode only): the Cian Stable Hybrid Vault (Test) proxy (added
    in review) accepts deposits only with a 180-second price quote signed by its stored price signer (no code, no
    ERC-1271 path); the live owner replaces it with updatePriceSigner. Redemptions need no signature. Refuter agreed
    (it simulated a deposit failing only on the signature); no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: deposits need a price quote whose ECDSA signer equals the stored price signer with no ERC-1271 path, and the live owner replaces it with updatePriceSigner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "9ff9cdee9b4d421d00b7f2776c7f2a268235e34e533bcb2a5fea5e76c0dc412b"
related: []
---

## What happens

This vault takes deposits at a token price signed with ECDSA by a stored price signer, valid for three minutes. If that signer's account takes real code, deposits are refused; an EIP-7702 delegation keeps working. The owner, a single key, can set a new signer.

## Evidence

- The [vault code](https://etherscan.io/address/0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49#code) recovers the price signature with ECDSA and reverts unless it matches the stored signer.
- The [vault code](https://etherscan.io/address/0x34dff72c31b077d11d6c6ee8885fe7e7b22c2d49#code) lets the owner replace the price signer with updatePriceSigner.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x34df...2d49, read from its disassembly. The two deposit functions (selectors 0x62b5710f and 0xefeb0a73) reach an internal routine that checks the deposit token is allowed, the signed token matches, the price is above zero and the price timestamp is within 180 seconds of the block (revert 'ERC20Facet: Invalid timestamp'). It then loads the price signer from the low 160 bits of storage slot 0x1b10...b1ef (also returned by selector 0x006f4daa), hashes the price struct (EIP-712) and recovers the signature with OpenZeppelin ECDSA, a staticcall to the precompile that forwards all gas. If the recovered address differs from the signer it reverts 'ERC20Facet: Invalid signature'. updatePriceSigner (0xf665567d) is onlyOwner, writes that slot and emits PriceSignerSet. The owner is an account with no code and 1,815 transactions; a simulated call from it succeeds and one from another address reverts with OwnableUnauthorizedAccount. The price signer 0x5777...2d57 has no code and has sent no transaction; it signs off-chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e, and the signature routine has no branch besides the equality check.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards all remaining gas (GAS before STATICCALL), so nothing breaks without the signer migrating.
- Ruled out: locked funds: the redeem request function (0x65b89f9f) does not reach the signature routine; the vault holds 1.73 USDC and no ETH at the block, and the other functions that take bytes are callable only by the stored position manager.
- Ruled out: an unused implementation: this address is the initialized proxy itself, with a set owner, price signer and about 299.5 shares outstanding.

### Questions

- Who holds the vault's 299.5 shares (team test accounts or outside users)? Only the share transfer logs show it, so whose money it is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
