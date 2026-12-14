---
id: air-fe29067d-signed-shortcut-lost
format: 2
title: Airdrop AIR holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  name: AIR
  code: bytecode
  code_url: https://etherscan.io/address/0xfe29067d5245b6276bcc47c1a6864f683db4ca49#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0f1e5b1b1d897aafc56577703eef4d47f1efd00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
  - justification
- id: no-1271
  selector: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: ec-call
  bytecode: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  has: 896001600160a01b0316816001600160a01b031614
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-err
  bytecode: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code carries the ERC20Permit invalid signature error text
  for:
  - evidence-1
- id: permit-ok
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001bf571676ed65c8398c862a7ffbe203d846b73eb29bbd48610f1d740f1983472fd21d52dcc92c3cd48bd43367b238a2ef93fd943a1d01d6c3d0ef9c2c2a79d63a9'
  is: ''
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001bf571676ed65c8398c862a7ffbe203d846b73eb29bbd48610f1d740f1983472fd21d52dcc92c3cd48bd43367b238a2ef93fd943a1d01d6c3d0ef9c2c2a79d63a9'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature under another owner reverts with the permit error
  for:
  - evidence-2
- id: approve-direct
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the permit owner approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - what
- id: typehash
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit signs the EIP-2612 Permit typehash
  for:
  - evidence-2
- id: domain
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0ddde4e2da2da9cd671a9093fe1a585349fd14547b3d6ad86fe82ae91bfc0292'
  says: the domain separator the accepted signature was built over
  for:
  - evidence-2
- id: nonce
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the owner's nonce is 0, the one the accepted permit used
  for:
  - evidence-2
- id: name
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: name()(string)
  is: Airdrop AIR
  says: the token calls itself Airdrop AIR
  for:
  - what
- id: symbol
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: symbol()(string)
  is: AIR
  says: the token's symbol is AIR at the block
  for:
  - name
- id: supply
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply at the block
  for:
  - notes
- id: owner
  call: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  fn: owner()(address)
  is: '0xf0f1e5b1b1d897aafc56577703eef4d47f1efd00'
  says: owner() answers a constant address at the block
  for:
  - notes
- id: code
  code: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  is: contract
  bytes: 2435
  says: the address runs 2,435 bytes of its own code, not a proxy
  for:
  - notes
- id: impl-slot
  storage: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe29067d5245b6276bcc47c1a6864f683db4ca49'
  is: '0'
  says: the token holds no ETH at the block
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The token is an unverified EIP-2612 build (name ''Airdrop AIR'', symbol AIR): permit recovers the
    signer with ecrecover and requires the result to equal the owner named in the call, reverting with ''ERC20Permit:
    invalid signature'' otherwise, while approve writes the caller''s allowance directly. Neither ERC-1271 selector
    is in the code, so a holder whose account takes real code loses the signed approval and an EIP-7702 delegation
    keeps it: a migration notice, INFORMATIONAL under PQ-19. The card is bytecode evidence and stays a candidate;
    the title and What happens carry the full name while the header keeps the symbol. The refuter agreed and the
    filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 2,435 bytes carry permit with an ecrecover STATICCALL at byte 1338, a masked owner equality at 1408, a deadline and nonce read; a signed permit is accepted at the block while another owner reverts, and approve writes the same allowance."
  claims: "984c754990ddc5a2c7fe57884ada6ad27ac5abfd0b076df996afe24b87ecfc7c"
related: []
---

## What happens

Airdrop AIR is an ERC-20 token whose permit sets an allowance for the address an ECDSA signature recovers. A holder whose account takes real code loses permit; approve still sets the allowance, and an EIP-7702 delegation still signs. It is live: a valid permit is accepted at the block.

## Evidence

- [The code](https://etherscan.io/address/0xfe29067d5245b6276bcc47c1a6864f683db4ca49#code) is unverified; permit recovers the signer with the ecrecover precompile and requires that address to be the owner named in the call.
- [The code](https://etherscan.io/address/0xfe29067d5245b6276bcc47c1a6864f683db4ca49#code) accepts a valid permit at the block and reverts with 'ERC20Permit: invalid signature' when another owner is named.
- [The code](https://etherscan.io/address/0xfe29067d5245b6276bcc47c1a6864f683db4ca49#code) sets the caller's own allowance in approve, with no signature.

## Reviewer notes

### Mechanism

The code is unverified: 2,435 bytes with no delegatecall, and the only call it makes is one STATICCALL. Selector 0xd505accf enters permit at 0x0258, which decodes (owner, spender, value, deadline, v, r, s) and jumps to 0x03c0. The body requires deadline >= block.timestamp (error 'ERC20Permit: expired deadline', 0x03c1-0x0414), reads nonces[owner] from mapping slot 6 and stores nonce+1 (0x0416-0x0464), builds the EIP-712 digest over PERMIT_TYPEHASH 0x6e71edae... with the hardcoded domain separator 0x0ddde4e2... (0x0466-0x04ee), and calls the precompile at 0x01 with all remaining gas (PUSH1 1 ... GAS STATICCALL, 0x053a-0x0550). It requires the returned address to be non-zero and equal to the owner argument (0x056d-0x0594, error 'ERC20Permit: invalid signature'), then writes allowance[owner][spender] in mapping slot 5 and emits Approval (0x05e1-0x064b). approve (0x0107 -> 0x0322) calls the same write at 0x05f8 with CALLER as the owner, so both paths set the same allowance slot. The code has no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit's only check of the holder is the recovered address against the owner argument (0x056d-0x0594).
- Ruled out: A fixed gas amount: the precompile gets all remaining gas (GAS STATICCALL at 0x054f-0x0550), so nothing fails on activation day with nobody migrating; the dossier lists no replay of this address's transactions.
- Ruled out: A signature another party holds and checks later: the permit is checked in the same call that sets the allowance.
- Ruled out: A closed or dormant path: a valid permit is accepted at the block, permit is public and ungated, and the code has no pause or owner-gated function that could turn it off.
- Ruled out: A missing direct path: approve from an address returns true at the block and writes the same allowance mapping (slot 5) that permit writes.
- Ruled out: A proxy or a clone: the address runs 2,435 bytes of its own code, makes no delegatecall, and the EIP-1967 implementation and admin slots are empty.
- Ruled out: An owner who can move the tokens: owner() returns a constant, and that constant appears in the code only in the getter at 0x0202, with no function gated on it.
- Ruled out: Holdings: it holds no ETH at the block, and the tool reads no priced token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
