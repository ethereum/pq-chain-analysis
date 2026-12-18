---
id: contract-5e9475b8-rotate-signer-before-migrating
format: 2
title: Bi DID registrations stop if the verifier key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the verifier key's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  code: bytecode
  code_url: https://etherscan.io/address/0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e#code
  proxy_of: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  copies: 2
  family: aba1cc883e26848297c8d71698e1809b
  upgradeable: 'yes'
  admin: '0x02c76b64d4e29fce439a6aa6be78f1a9751ae876'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new verifier with setVerifier before the current verifier key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 610160549091506001600160a01b0316612376828561310b565b6001600160a01b03161494935050505056
  says: the recovered signer is compared for equality with the address stored in slot 0x160
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all gas
  for:
  - what
- id: sigfail
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 4269204449443a205369676e617475726520766572696669636174696f6e2066
  says: 'registration reverts with ''Bi DID: Signature verification failed'' when the check fails'
  for:
  - what
- id: setverifier
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 5b61182a612117565b61016080547fffffffffffffffffffffffff0000000000000000000000000000000000000000166001600160a01b038316908117909155
  says: setVerifier runs the owner check and then overwrites the verifier in slot 0x160
  for:
  - action
  - evidence-1
  - justification
- id: owner
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 5b6097546001600160a01b03163314
  says: the owner check compares the caller with the owner in slot 0x97
  for:
  - action
  - justification
- id: ownerlive
  call: '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  fn: owner()(address)
  is: '0x02c76b64d4e29fce439a6aa6be78f1a9751ae876'
  says: the owner is set
  for:
  - action
- id: ownernonce
  nonce: '0x02c76b64d4e29fce439a6aa6be78f1a9751ae876'
  min: 144
  says: the owner is an account that sends transactions
  for:
  - justification
- id: verifier
  storage: '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  slot: '0x160'
  is: '0x000000000000000000000000b3c979d68e2d57030f43ce2410d6231ff297cfa1'
  says: the stored verifier is 0xb3c9…cfa1
  for:
  - what
- id: verifiercode
  code: '0xb3c979d68e2d57030f43ce2410d6231ff297cfa1'
  is: empty
  says: the verifier account has no code today
  for:
  - what
- id: status
  call: '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  fn: status()(uint8)
  is: '2'
  says: registration is open (status not 0)
  for:
  - what
- id: statusread
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 4269204449443a2049742773206e6f742074696d6520746f2072656769737465
  says: registration reverts 'It's not time to register yet' in the closed status
  for:
  - what
- id: tx
  tx: '0x29dbf1c0001951256743b0b6234fddca6bc91670083e97de6c20408629d28f04'
  to: '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  ok: true
  says: a registration call to the proxy succeeded
  for:
  - evidence-2
- id: withdraw
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 5b611498612117565b600261012d54
  says: withdraw, which sends out the held ETH, starts with the owner check
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e9475b8db383387922d0aba50d6b5c5b8dd1d9e'
  is: '0'
  says: the proxy holds no ETH
  for:
  - whose
- id: withdrawmsg
  bytecode: '0xeda01738abe78ef9941a89cce82aad676e1eb3ac'
  has: 4269204449443a20496e73756666696369656e742062616c616e63652e
  says: 'withdraw reverts ''Bi DID: Insufficient balance.'' when nothing is held'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-5e9475b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: registration does not need the verifier''s signature only; the owner (0x359539b0) and
    owner-listed payers (0xb42a5725) register without one. Say public registration needs the verifier''s signature
    while the owner keeps an unsigned path. (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Bi DID public registration needs a signature from one stored verifier
    key, which the live owner can replace (setVerifier). Bytecode evidence, candidate. Reader corrected what-1 per
    the refuter''s one objection: dropped ''only'', since the owner and owner-listed payers register without a signature.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovery compared with stored verifier, owner setVerifier; state stated: registration open (status 2), signed registration tx cited"
  claims: "44b44c7f6afb940de919da30d246fe713dc64c59141fd7ad34756c3664b02352"
related: []
---

## What happens

Bi Decentralized Identity's public registration needs an ECDSA signature from one stored verifier key, and registration is open. If that key's account moves to real code, signatures stop matching and registrations fail; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0xeda01738abe78ef9941a89cce82aad676e1eb3ac#code) compares the recovered signer with the stored verifier, which the owner can replace.
- A [registration](https://etherscan.io/tx/0x29dbf1c0001951256743b0b6234fddca6bc91670083e97de6c20408629d28f04) signed by the verifier succeeds.

## Reviewer notes

### Mechanism

Proxy (UUPS, EIP-1967) to unverified implementation 0xeda0…b3ac. Registration (selector 0x10a91bce, payable) requires status != 0 (status byte in slot 0x15f, now 2), a per-wallet limit, block.timestamp <= the signed deadline, and a free name; it then hashes the arguments with the caller and chain id, wraps the hash as an eth_sign message and requires that OpenZeppelin ECDSA recover (precompile 0x01, all gas forwarded) equals the address in slot 0x160 (the verifier, 0xb3c9…cfa1), else reverts 'Signature verification failed'. setVerifier (0x5437988d) is guarded by the onlyOwner check against slot 0x97 and overwrites slot 0x160. The owner 0x02c7…e876 is an EOA with 144 transactions. The price is read from an oracle contract at slot 0x15f. The verifier key has sent no transaction and has no code: it signs off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 0x01 forwards GAS.
- Ruled out: a closed path: status() is 2, and registration reverts only when it is 0.
- Ruled out: an unused address: the proxy is initialized (owner set, verifier set) and recovered the verifier 8,652 times up to block 20,683,073 per the dossier; one copy of the code exists elsewhere (not named in the dossier).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
