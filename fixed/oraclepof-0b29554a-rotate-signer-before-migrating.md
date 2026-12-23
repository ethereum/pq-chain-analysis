---
id: oraclepof-0b29554a-rotate-signer-before-migrating
format: 2
title: OraclePoF stops if its owner's bank key account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Proofs fail once the owner's account takes real code, until the owner sets a new bank key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  name: OraclePoF
  code: verified
  code_url: https://etherscan.io/address/0x0b29554a4a1a68199f5ab93841aaec4ba7cca097#code
  copies: 2
  family: 6ea3406f1457c4c987624bf082775e31
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new bank key with setBankPublicKey before the owner account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: onlyowner
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  lines:
  - 45
  - 51
  has: ) external onlyOwner {
  says: submitProof can be called only by the owner
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  line: 90
  has: address signer = ecrecover(ethSignedMessage, v, r, s);
  says: the signer of the proof is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  line: 92
  has: return signer == bankPublicKey;
  says: the recovered address must equal the stored bank key
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  line: 64
  has: require(isValid, "Bank signature invalid");
  says: a signature from any other address reverts with Bank signature invalid
  for:
  - evidence-1
  - justification
  - what
- id: fulfill
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  line: 72
  has: IRAWToken(rawToken).fulfill(requestId, txHash, amount, to);
  says: an accepted proof is passed to the token contract's fulfill
  for:
  - evidence-2
  - what
- id: setkey
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  lines:
  - 32
  - 34
  has: function setBankPublicKey(address _bankKey) external onlyOwner {
  says: the owner can replace the bank key at any time
  for:
  - action
  - justification
  - what
- id: settoken
  source: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  file: contracts/OraclePoF.sol
  lines:
  - 27
  - 29
  has: function setRawToken(address _rawToken) external onlyOwner {
  says: the owner can replace the token address at any time
  for:
  - evidence-2
- id: owner
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: owner()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the owner is 0xc946...5e1f
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: bankkey
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: bankPublicKey()(address)
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  says: the bank key is the owner's own address, 0xc946...5e1f
  for:
  - justification
  - what
  - whose
- id: ownercode
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: empty
  says: the owner and bank key account has no code
  for:
  - action
- id: ownernonce
  nonce: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  min: 445
  says: the owner has sent at least 445 transactions
  for:
  - action
- id: ownernonce2
  nonce: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: 418
  at: 26000000
  says: the owner had sent 418 transactions at block 26,000,000, so it is still active
  for:
  - notes
- id: rawtoken
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: rawToken()(address)
  is: '0x8b6be99e32469c239d18368aa0adae9eb703bb79'
  says: the token address is 0x8b6b...bb79
  for:
  - evidence-2
  - what
- id: tokencode
  code: '0x8b6be99e32469c239d18368aa0adae9eb703bb79'
  is: empty
  says: the token address has no code
  for:
  - evidence-2
  - what
- id: tokendeploy
  storage: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  slot: 1
  is: '0x8b6be99e32469c239d18368aa0adae9eb703bb79'
  at: 23060828
  says: the token address was set at deployment, block 23,060,828, the same as now
  for:
  - notes
- id: keyset
  storage: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  slot: 2
  is: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  at: 23070000
  says: the bank key was already the owner's address at block 23,070,000
  for:
  - notes
- id: deployed
  code: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  is: empty
  at: 23060827
  says: the contract had no code at block 23,060,827, before its deployment
  for:
  - notes
- id: simrevert
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: submitProof(bytes32,uint256,address,string,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 1
  - '0x2222222222222222222222222222222222222222'
  - cid
  - '0x8830f4588f11da274558659ec54e1813300c8efbee1746a6b8912aee5ba2e0521fe47532de03b30c2b2e68fc5cc52a8be7cc05f2ce8032362471c7520c12818f1c'
  from: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  override:
    '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: true
  says: an owner call with a valid signature from a test bank key reverts, because the token address has no code
  for:
  - evidence-2
  - what
- id: simok
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: submitProof(bytes32,uint256,address,string,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 1
  - '0x2222222222222222222222222222222222222222'
  - cid
  - '0x8830f4588f11da274558659ec54e1813300c8efbee1746a6b8912aee5ba2e0521fe47532de03b30c2b2e68fc5cc52a8be7cc05f2ce8032362471c7520c12818f1c'
  from: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  override:
    '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    '0x8b6be99e32469c239d18368aa0adae9eb703bb79':
      code: '0x00'
  is: []
  says: the same call succeeds once code is placed at the token address
  for:
  - evidence-2
  - what
- id: simzero
  call: '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  fn: submitProof(bytes32,uint256,address,string,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 1
  - '0x2222222222222222222222222222222222222222'
  - cid
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  override:
    '0x8b6be99e32469c239d18368aa0adae9eb703bb79':
      code: '0x00'
  reverts_with: Bank signature invalid
  says: a signature that recovers zero, as EIP-8151 returns for a signer with real code, reverts with Bank signature
    invalid
  for:
  - evidence-1
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b29554a4a1a68199f5ab93841aaec4ba7cca097'
  is: 0
  says: the contract holds 0 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0b29554a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OraclePoF: owner-only submitProof also needs an ECDSA signature from the stored bank key, which
    is the owner''s own account 0xc946 (no code, active). If it takes code, proofs fail ''Bank signature invalid''
    until the owner calls setBankPublicKey, which it can still do after migrating. Dormant: the token address has
    no code, so every proof reverts; the owner can reopen it with setRawToken. It holds 0 ETH. LOW -> INFORMATIONAL
    PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: submitProof requires the stored bank key's ECDSA signature; source and pinned checks confirm the dormant token path, owner-controlled reopening and key rotation, with no duplicate."
  claims: "3b6f28be3e4932a1054faa187fd76447b74b4fdf9351499eb213d45adb30cc3e"
related: []
---

## What happens

OraclePoF passes a funds proof to its token only when its owner submits it signed with ECDSA by the stored bank key, which is the owner's own address. If that account takes real code, proofs fail until the owner sets a new key. Today all proofs revert: its token address has no code.

## Evidence

- [submitProof](https://etherscan.io/address/0x0b29554a4a1a68199f5ab93841aaec4ba7cca097#code) is owner-only and needs the bank key's signature; a zero recovery reverts with "Bank signature invalid".
- [The token address](https://etherscan.io/address/0x8b6be99e32469c239d18368aa0adae9eb703bb79) has no code, so submitProof reverts until the owner sets a token with setRawToken.

## Reviewer notes

### Mechanism

submitProof is owner-only (lines 45-51). It marks the proof submitted, builds the personal-sign hash of (txHash, amount, to), recovers the signer with the ecrecover precompile (line 90) and requires it to equal the stored bankPublicKey (lines 92, 64), else it reverts with "Bank signature invalid". A recovery of zero, which EIP-8151 returns for a signer with real code, reverts the same way, as a simulated call with a zero signature shows. An accepted proof calls fulfill on rawToken (line 72). At the block the owner and bankPublicKey are the same account, 0xc946...5e1f, which has no code and has sent 445 transactions (418 at block 26,000,000). rawToken is 0x8b6b...bb79, set at deployment (block 23,060,828) and unchanged; it has no code, so the call to fulfill reverts: a simulated owner call with a test key in place of the bank key reverts, and succeeds once code is placed at the token address. The signed path is dormant: the owner can reopen it with setRawToken (lines 27-29) and replace the key with setBankPublicKey (lines 32-34), both owner-only, which an owner whose account has real code can still call. The bank key has been the owner's address since block 23,070,000. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a bank key with real code: verifyBankSignature only compares the ecrecover result with the stored key (lines 90-92).
- Ruled out: a fixed gas budget for the recovery: line 90 uses Solidity's built-in ecrecover, which forwards the remaining gas, so nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the contract sets its token in its constructor, is not upgradeable, and has run at this address since block 23,060,828.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
