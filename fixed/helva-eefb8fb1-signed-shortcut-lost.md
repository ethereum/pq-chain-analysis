---
id: helva-eefb8fb1-signed-shortcut-lost
format: 2
title: Helva holders lose their permit when their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses the signed path by moving its account to real code; a direct approve from the account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  name: Helva
  code: bytecode
  code_url: https://etherscan.io/address/0xeefb8fb1795909484e52ae73b695e3e64ac4347a#code
  copies: 1
  upgradeable: 'no'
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
- id: code
  code: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  is: contract
  bytes: 3691
  says: the address runs 3,691 bytes of its own code at the block
  for:
  - evidence-1
  - what
- id: name-fn
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: name()(string)
  is: Helva
  says: the token answers name() as Helva
  for:
  - name
  - what
- id: permit-selector
  selector: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-selector
  selector: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-3
  - what
- id: no-1271-final
  selector: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ec-call
  bytecode: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  has: 5282805260015afa
  says: the code holds the ecrecover call sequence, once, with all gas given to address 1
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  - '2000000000'
  - '27'
  - '0xbe34c790f189a3263cc9fe3a82e7e6963c1f1559a736a01b516dadec61f1dc75'
  - '0x2a4525af9592dcd7150c7d843da9575e945b91b225d73ddd327b38a0d768d335'
  is: 0x
  says: a permit signed by the holder is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  - '2000000000'
  - '27'
  - '0xbe34c790f189a3263cc9fe3a82e7e6963c1f1559a736a01b516dadec61f1dc75'
  - '0x2a4525af9592dcd7150c7d843da9575e945b91b225d73ddd327b38a0d768d335'
  reverts_with: '0x868488c3'
  says: the same signature with another address named as the holder reverts
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  is: true
  says: the holder sets the same allowance by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: totalSupply()(uint256)
  is: '900000000000000000000000000'
  says: 900,000,000 tokens exist at 18 decimals
  for:
  - what
- id: nonce
  call: '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  fn: nonces(address)(uint256)
  args:
  - '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  is: '0'
  says: the holder's permit nonce is 0, the nonce the accepted permit used
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeefb8fb1795909484e52ae73b695e3e64ac4347a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Helva is an unverified ERC-20 whose permit recovers the signer with ecrecover and accepts it only
    when it equals the holder named in the call, reverting otherwise, with neither ERC-1271 selector in the code,
    while approve sets the caller''s allowance directly. A holder whose account takes real code loses the signed
    approval and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. Its signed message
    is not the standard EIP-2612 one (custom typehash, deadline not signed), which the card does not rely on. The
    card is bytecode evidence and stays a candidate. The refuter agreed, emulated the change by stubbing the precompile
    and saw the permit revert, and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers the signer and requires it to equal the owner (another owner reverts 0x868488c3), no ERC-1271 selector is present, approve sets the same allowance, and permit reverts when address 1 returns nothing."
  claims: "a653b677247fc538f1de55fd72d1baa6b97aa59947ecb4e24761fd9098ecfd45"
related: []
---

## What happens

Helva is a token with 900 million supply. A permit lets a holder approve a spender; the code accepts it only when the recovered signer is the holder named in the call. A holder whose account takes real code loses that permit; a direct approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xeefb8fb1795909484e52ae73b695e3e64ac4347a#code) is unverified: permit uses ecrecover and accepts it only when it is signed by the holder named in the call.
- [The code](https://etherscan.io/address/0xeefb8fb1795909484e52ae73b695e3e64ac4347a#code) has neither ERC-1271 selector, so an account with real code is never asked another way.
- [The code](https://etherscan.io/address/0xeefb8fb1795909484e52ae73b695e3e64ac4347a#code) lets the holder set the same allowance by a direct approve, which returns true at the block.

## Reviewer notes

### Mechanism

The code is unverified: 3,691 bytes, 16 selectors, one ecrecover site. Selector 0xd505accf enters permit at 0x0206, which checks calldata size and v's byte range, requires deadline >= block.timestamp, loads nonces[owner] from mapping slot 2, rejects a nonce of 2^256-1, writes nonces[owner] = nonce + 1, hashes keccak(abi.encode(0xed6a4990..., owner, spender, value, nonce)) and the digest keccak(0x1901 || domainSeparator || structHash), stores digest, v, r, s at 0x00-0x7f and staticcalls address 1 with all gas (0x031f-0x0327). The returned word is masked to an address and required non-zero and equal to the owner argument (0x0338-0x039c); otherwise the call reverts with the custom error 0x868488c3. It then writes allowance[owner][spender] = value (slot 1) and logs Approval. approve(address,uint256) (0x0604 -> 0x061d) writes allowance[CALLER][spender] and returns true. Neither isValidSignature selector is in the dispatcher, so a signer with real code is never asked another way. The address has no EIP-1967 implementation slot and no owner function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is among the dispatcher's PUSH4 values, so an account with real code is never asked another way.
- Ruled out: A fixed gas amount: the permit body gives the precompile all gas (GAS STATICCALL at 0x0327), so no call fails on activation day; the dossier's replay record holds no run of this address's transactions.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that writes the allowance, so it is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a permit signed by the holder is accepted at block 26,438,999 and the permit body reads no pause flag.
- Ruled out: A missing direct path: approve from the holder's own account returns true at the block and writes the same allowance the permit writes.
- Ruled out: An implementation used only through proxies: the code holds no delegatecall, the EIP-1967 implementation slot is empty and the address runs its own 3,691 bytes.
- Ruled out: The token has no owner function and the study lists no other address with this code; this card is this address's own.

### Questions

- Who runs this token? It has no owner function and no verified source, so the action is addressed to whoever maintains it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
