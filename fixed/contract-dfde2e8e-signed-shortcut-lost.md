---
id: contract-dfde2e8e-signed-shortcut-lost
format: 2
title: Wallet keys lose signing for each other once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a key's account takes real code, and that key can then still send the invocation
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  code: bytecode
  code_url: https://etherscan.io/address/0xdfde2e8e3e48114ec492b397905fd2b1f014c936#code
  copies: 157
  family: bf1faaaaf849b265e8269354b0915506
  upgradeable: 'no'
value:
  usd: 1079
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before either key's account takes real code, its holder plans to send invocations from it directly, or replaces
  it with setAuthorized.
evidence_level: bytecode
checks:
- id: authversion
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: authVersion()(uint256)
  is: '2923003274661805836407369665432566039311865085952'
  says: 'authVersion is 2 shifted left by 160 bits: one emergency recovery has run'
  for:
  - evidence-1
- id: auth
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: authorizations(uint256)(uint256)
  args:
  - '3439126274413422642089302635776163416361417891816'
  is: '670444354230931739576615987397043554457394597988'
  says: key 0x5a67…dfe8 is authorized under the current authVersion with cosigner 0x756f…d064
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: key-nonces
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: nonces(address)(uint256)
  args:
  - '0x5a67c17857fc7848877fae00b2f343f450ccdfe8'
  is: '82'
  says: the wallet has executed 82 invocations signed by the authorized key
  for:
  - evidence-1
  - what
- id: key-nonce
  nonce: '0x5a67c17857fc7848877fae00b2f343f450ccdfe8'
  is: 0
  says: the authorized key has never sent a transaction
  for:
  - evidence-1
- id: key-code
  code: '0x5a67c17857fc7848877fae00b2f343f450ccdfe8'
  is: empty
  says: the authorized key has no code
  for:
  - evidence-1
- id: cosigner-code
  code: '0x756fc3bd590f7643b78d1c2666e778e4c957d064'
  is: empty
  says: the cosigner has no code
  for:
  - evidence-1
- id: recovery
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: recoveryAddress()(address)
  is: '0x97d7eba89c76bc9f46ec8f331c2561592bab86ec'
  says: the recovery address
  for:
  - evidence-2
- id: recovery-code
  code: '0x97d7eba89c76bc9f46ec8f331c2561592bab86ec'
  is: empty
  says: the recovery address has no code
  for:
  - evidence-2
- id: recovery-guard
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: emergencyRecovery(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '2'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: sender must be recovery address
  says: emergencyRecovery refuses any sender but the recovery address
  for:
  - evidence-2
- id: sel-recovery
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: emergencyRecovery(address,uint256)
  says: the code has emergencyRecovery, which installs a new key pair
  for:
  - evidence-2
- id: sel-setauth
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: setAuthorized(address,uint256)
  says: the code has setAuthorized
  for:
  - action
- id: setauth-guard
  call: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: setAuthorized(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '2'
  from: '0x5a67c17857fc7848877fae00b2f343f450ccdfe8'
  reverts_with: must be called from `invoke()`
  says: setAuthorized runs only from an invocation of the wallet
  for:
  - action
- id: sel-signer-sends
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: invoke1SignerSends(uint8,bytes32,bytes32,bytes)
  says: the code has the function where the authorized key sends and the cosigner signs
  for:
  - action
  - justification
  - what
- id: sel-cosigner-sends
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: invoke1CosignerSends(uint8,bytes32,bytes32,uint256,bytes)
  says: the code has the function where the cosigner sends and the authorized key signs
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - what
- id: no-1271-legacy
  selector: '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature
  for:
  - what
- id: ref-signer-sends
  ref: https://github.com/dapperlabs/dapper-contracts/blob/f295217fd98f2d51938c66e48ff3025c1cbdd2f5/contracts/Wallet/CoreWallet.sol#L427-L456
  says: in the published 1.0.1 source, invoke1SignerSends recovers the cosigner and accepts the sender as the authorized
    key
  for:
  - action
  - justification
  - what
- id: ref-cosigner-sends
  ref: https://github.com/dapperlabs/dapper-contracts/blob/f295217fd98f2d51938c66e48ff3025c1cbdd2f5/contracts/Wallet/CoreWallet.sol#L381-L412
  says: in the published 1.0.1 source, invoke1CosignerSends recovers the authorized key and accepts the sender as
    its cosigner
  for:
  - action
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdfde2e8e3e48114ec492b397905fd2b1f014c936'
  is: '597716071975961054'
  says: the wallet holds about 0.598 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfde2e8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to signed-shortcut-lost (PQ-19, INFORMATIONAL), candidate on bytecode. A two-key
    wallet (Dapper CoreWallet selectors, VERSION 1.0.0): an invocation needs one key to send and the other''s ECDSA
    signature, so a key whose account takes real code loses only its signed path and can still send itself; no ERC-1271
    path, no fixed gas. If both keys migrate, only the recovery address can set a new pair. It holds 0.598 ETH.
    The refuter agreed, with no objections, noting the cited published source is 1.0.1 while this runs 1.0.0; the
    claims hold on the code here.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key 0x5a67 is authorized with cosigner 0x756f (both codeless), no ERC-1271; invoke1SignerSends/invoke1CosignerSends exist and per CoreWallet source let either key send"
  claims: "fd64e5f8f5a457db507092a2a364c5ba68c67410af899e0a07bb8984d87236b8"
related: []
---

## What happens

This wallet acts when its authorized key and that key's cosigner both approve: one sends the invocation, the other signs it with ECDSA. A key whose account takes real code can no longer sign here, but can still send; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet](https://etherscan.io/address/0xdfde2e8e3e48114ec492b397905fd2b1f014c936) authorizes key 0x5a67…dfe8, which has signed 82 invocations and sent no transaction, with cosigner 0x756f…d064.
- Its [recovery address](https://etherscan.io/address/0x97d7eba89c76bc9f46ec8f331c2561592bab86ec) can replace both keys without a signature; nobody else can.

## Reviewer notes

### Mechanism

Unverified code, VERSION 1.0.0; its selectors and revert strings match Dapper Labs' published CoreWallet (1.0.1 at the linked commit). authorizations[authVersion + key] holds each authorized key's cosigner. invoke1CosignerSends (0x9ada56c4) recovers the authorized key from a signature and requires the sender to be its cosigner; invoke1SignerSends (0x57e61e29) recovers the cosigner from a signature and requires the sender to be the authorized key; invoke2 (0x073d6eff) recovers both; invoke0 needs a key that is its own cosigner. At the block authVersion is 2, the authorized key is 0x5a67c178…dfe8 (an EOA without code, nonce 0, wallet nonce 82) and its cosigner is 0x756fc3bd…d064 (an EOA without code, nonce 1,086). A key whose account takes real code no longer recovers, so the invocations it signs stop, but it can send the other function itself with the other key's signature. If both keys take real code, the signed paths stop until the recovery address 0x97d7eba8…86ec (an EOA, nonce 1) calls emergencyRecovery (0x727b7acf), which bumps authVersion and installs a new key pair. setAuthorized (0xbf4fb0c0) can be called only from an invocation.

### Checks

- Header facts: this address alone, at block 26,438,999; 157 addresses run this code.
- Ruled out: a fixed gas amount: the four recovery calls forward all remaining gas (GAS right before CALL); the only constant, 30,000, is on the ERC-165 STATICCALL, not on a recovery.
- Ruled out: an ERC-1271 path for a key with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the wallet asks no account, it only recovers.
- Ruled out: a signature relied on before it is checked: each signature is recovered in the same call that executes it, so this is not a rechecked signature.
- Ruled out: the earlier authorized key 0xa5d24831…8820 (authVersion 1) was cleared by an emergency recovery: its entry under authVersion 2 is zero.
- Ruled out: 156 other addresses run this code with their own keys and state; this card covers this address only.

### Questions

- This address runs version 1.0.0, which has no verified source; the reading of invoke1SignerSends (the authorized key sends, the recovered cosigner must match) rests on the decompiled bytecode and on the published 1.0.1 source. Can someone confirm it for 1.0.0, for example by replaying a real invoke1SignerSends call of this code family?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
