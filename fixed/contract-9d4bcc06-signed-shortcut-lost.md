---
id: contract-9d4bcc06-signed-shortcut-lost
format: 2
title: Identity wallet loses signed execute if its key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the signed path; the privileged key can still call executeBySender directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d4bcc065788787515f9baac673bf44cfb9d389c#code
  copies: 2065
  family: 7afdaae8c65efc8ea4b6ca93035d7251
value:
  usd: 518
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call executeBySender directly, or grant a new key with setAddrPrivilege, before the key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a'
  file: Identity.sol
  line: 465
  has: address signer = SignatureValidator.recoverAddr(hash, signatures[i]);
  says: execute recovers the signer of each transaction
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a'
  file: Identity.sol
  line: 134
  has: return ecrecover(hash, v, signature[1], signature[2]);
  says: recoverAddr ends in plain ecrecover
  for:
  - evidence-1
- id: privcheck
  source: '0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a'
  file: Identity.sol
  line: 467
  has: require(privileges[signer] >= uint8(PrivilegeLevel.Transactions), 'INSUFFICIENT_PRIVILEGE_TRANSACTION');
  says: the recovered signer must hold the Transactions privilege
  for:
  - evidence-1
  - justification
  - what
- id: sender-src
  source: '0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a'
  file: Identity.sol
  line: 484
  has: require(privileges[msg.sender] >= uint8(PrivilegeLevel.Transactions), 'INSUFFICIENT_PRIVILEGE_SENDER');
  says: executeBySender accepts a privileged caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a'
  file: Identity.sol
  lines:
  - 420
  - 425
  has: function setAddrPrivilege(address addr, uint8 privLevel)
  says: the wallet itself can set any key's privilege
  for:
  - action
- id: code
  bytecode: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  has: 96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a
  says: the proxy delegates to this Identity implementation
  for:
  - notes
- id: priv
  call: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  fn: privileges(address)(uint8)
  args:
  - '0x0d4e783f2e9c6fa95cc2aaf4f1fbe0e5f0219c17'
  is: '2'
  says: the key that signed holds the Transactions privilege
  for:
  - what
  - whose
- id: keycode
  code: '0x0d4e783f2e9c6fa95cc2aaf4f1fbe0e5f0219c17'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: sender-ok
  call: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  fn: executeBySender((address,uint256,address,uint256,address,uint256,bytes)[])()
  args:
  - - - '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
      - 1
      - '0x0000000000000000000000000000000000000000'
      - 0
      - '0x000000000000000000000000000000000000dead'
      - 0
      - 0x
  from: '0x0d4e783f2e9c6fa95cc2aaf4f1fbe0e5f0219c17'
  is: 0x
  says: the privileged key can run a transaction directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-other
  call: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  fn: executeBySender((address,uint256,address,uint256,address,uint256,bytes)[])()
  args:
  - - - '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
      - 1
      - '0x0000000000000000000000000000000000000000'
      - 0
      - '0x000000000000000000000000000000000000dead'
      - 0
      - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: INSUFFICIENT_PRIVILEGE_SENDER
  says: an unprivileged caller cannot
  for:
  - evidence-2
- id: nonce
  call: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  fn: nonce()(uint256)
  is: '1'
  says: one transaction has run through the wallet
  for:
  - what
- id: nonce-old
  call: '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  fn: nonce()(uint256)
  at: 12025425
  is: '1'
  says: that transaction had already run at block 12,025,425 (March 2021)
  for:
  - what
- id: tx
  tx: '0x6225e8ed8adbc958141cf3e4565ed0d4d5a59d4e773c6bb54198c292b2f16683'
  to: '0xd5a1c8a5ea507ea459216ff34939cae3326dba6f'
  ok: true
  says: the deploy-and-execute transaction that ran it succeeded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  is: '258770275160875508'
  says: the wallet holds 0.26 ETH
  for:
  - evidence-3
  - whose
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d4bcc065788787515f9baac673bf44cfb9d389c'
  is: '51496367550000000000'
  says: the wallet holds 51.5 DAI
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d4bcc06, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An Identity wallet (AmbireOS-style): execute runs a signed transaction only when ECDSA recovers
    a key it holds at the Transactions privilege level, while executeBySender lets that key run the same transactions
    directly. A key whose account takes real code loses only the signed path: moved to signed-shortcut-lost (PQ-19),
    INFORMATIONAL, from the old LOW, as the confirmed sibling card identity-aed1cdc3-signed-shortcut-lost. Dormant:
    its one signed transaction ran in 2021. No team named (only an explorer label). The refuter agreed (checked
    live against the verified Identity.sol code). Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires the ecrecover signer to hold privilege >= Transactions (Identity.sol:465,467,134), while executeBySender (481-495) accepts the same key directly; node calls agree"
  claims: "96012ca78322deed0b5e36646a7974eeb9141a4296cd3316c73547f12cea24f4"
related: []
---

## What happens

This wallet runs a signed transaction only if execute recovers, by ECDSA, a key it holds at the Transactions level. If that key's account takes real code, execute fails; an EIP-7702 delegation keeps working, and the key can still call executeBySender directly. Its one signed transaction ran in 2021.

## Evidence

- [execute](https://sourcify.dev/server/repo-ui/1/0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a) recovers its signer with ECDSA and requires it to hold the Transactions privilege.
- [executeBySender](https://sourcify.dev/server/repo-ui/1/0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a) accepts the same privileged key as caller, with no signature.
- The wallet [holds](https://etherscan.io/address/0x9d4bcc065788787515f9baac673bf44cfb9d389c) about 0.26 ETH and 51 DAI.

## Reviewer notes

### Mechanism

The address is a 129-byte proxy that delegate-calls a constant Identity implementation 0x96e3cb4b4632ed45363ff2c9f0fbec9b583d9d3a. execute (Identity.sol, lines 449-477) hashes each transaction, recovers its signer through SignatureValidator.recoverAddr (line 465), which ends in plain ecrecover for every signature mode (line 134), and requires privileges[signer] >= Transactions (line 467). executeBySender (lines 481-495) accepts the same privilege from msg.sender with no signature. setAddrPrivilege (lines 420-425) changes a key's privilege, callable only by the wallet itself, i.e. through execute or executeBySender. The key 0x0d4e783f2e9c6fa95cc2aaf4f1fbe0e5f0219c17 holds level 2 and has no code; it signed the wallet's one execute (nonce 0 to 1) in a deploy-and-execute transaction at block 12,025,424.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,065 addresses run this code.
- Ruled out: a key fixed or replaceable only by signature (stored-key notice): executeBySender is a direct unsigned path the same key can use, read on chain (the key succeeds, an unprivileged caller reverts).
- Ruled out: an ERC-1271 path: recoverAddr has none; every mode ends in ecrecover (line 134).
- Ruled out: a break with nobody migrating: the recovery gets no fixed gas.
- Ruled out: an unset key: privileges of the recovered key is 2 at the block.
- Ruled out: other copies of this code (about 2,065 addresses): their keys and holdings are their own and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
