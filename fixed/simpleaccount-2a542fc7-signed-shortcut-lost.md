---
id: simpleaccount-2a542fc7-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses signed user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x27e29ab8e7558a020434c95079b4aac4b58445f1#code
  proxy_of: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  copies: 15
  family: 3684f19f3d2d0abd0de08662be1dd493
  upgradeable: 'yes'
  admin: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
value:
  usd: 187
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027e29ab8e7558a020434c95079b4aac4b58445f1'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - what
- id: recover
  source: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  file: SimpleAccount.sol
  line: 202
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - what
- id: permit
  source: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  file: SimpleAccount.sol
  lines:
  - 81
  - 83
  has: if (recoveredAddress != owner) {
  says: a session permit passes only if ECDSA recovers the stored owner
  for:
  - what
- id: no1271
  selector: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  file: SimpleAccount.sol
  line: 195
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute accepts the EntryPoint or a direct call from the owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: upg-src
  source: '0x27e29ab8e7558a020434c95079b4aac4b58445f1'
  file: SimpleAccount.sol
  line: 89
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: an upgrade needs the owner or the account itself as caller
  for:
  - action
  - evidence-2
- id: owner
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  fn: owner()(address)
  is: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
  says: the account's owner
  for:
  - what
  - whose
- id: owner-code
  code: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
  is: 26
  says: the owner has sent 26 transactions
  for:
  - notes
- id: ep
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  fn: entryPoint()(address)
  is: '0x4e1e998d1f1e1303ba33a0faae64f452c43fbe81'
  says: the EntryPoint the account trusts
  for:
  - notes
- id: exec-owner
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: exec-other
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - notes
- id: own-owner
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  data: '0x4f1ef28600000000000000000000000027e29ab8e7558a020434c95079b4aac4b58445f100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xae8f94d4460a855ad13d75f1f3e0212182de7d2e'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: own-other
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  data: '0x4f1ef28600000000000000000000000027e29ab8e7558a020434c95079b4aac4b58445f100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a542fc719b628536de6ef9320df3636c12e0443'
  is: '103872782178094083'
  says: the account holds 0.104 ETH
  for:
  - notes
- id: acct-nonce
  call: '0x2a542fc719b628536de6ef9320df3636c12e0443'
  fn: nonce()(uint256)
  is: '1'
  says: the account's own permit and session counter is 1
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x4e1e998d1f1e1303ba33a0faae64f452c43fbe81'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the account's entry point 0x4e1e998d... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a542fc7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleAccount (WINR account, verified): user operations and session permits need the owner''s ECDSA
    signature (no ERC-1271); the owner is written only by the initializer, which has run, but the owner (0xae8f94d4,
    no code, 26 txs) can still call execute and upgradeToAndCall directly, so it is signed-shortcut-lost (PQ-19):
    moved. Holds 0.1039 ETH (the owner''s); EntryPoint deposit not counted. Project empty (no team line). INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SimpleAccount (WINR account, verified): user operations and session permits need the owner's ECDSA signature (no ERC-1271); the owner is written only by the initializer, which has run, but the owne..."
  claims: "c53c7b4bdc01acbb8655cb2ede2218cafcf4774f94ea56ed2e6defbe3a979765"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "68c5e090a398c37081d0ff8744116c20cbfda42de725df6d4335a4d22ff8c6e2"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the owner before any owner code can vouch; a self-sent authorize runs the owner's code first, so only the signed user-operation shortcut is lost."
  claims: "524a562693bd445f413ad556d8cb5c15b8660f0405eae8c9794683fcbb9062e2"
related: []
---

## What happens

The owner signs this smart account's user operations with ECDSA and grants session permits by signature. If the owner's account takes real code, it can send its own operation to the account's entry point, or authorize itself: its wallet runs first and vouches. It can also call execute directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x27e29ab8e7558a020434c95079b4aac4b58445f1#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x27e29ab8e7558a020434c95079b4aac4b58445f1#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of the verified SimpleAccount 0x27e29ab8 (named WINR Account in its EIP-712 domain), whose EntryPoint is 0x4e1e998d. validateUserOp calls _validateSignature, which compares the stored owner with ECDSA.recover of the user operation hash (line 202). authorize grants a session key only on an EIP-712 permit that ECDSA recovers to the owner (verifySigner, lines 81-83); call then runs a session key's signed call (lines 115-119, 137-143). OpenZeppelin's recover calls ecrecover with all gas and no code check. The owner is set only in initialize; no function replaces it, so the old row's signer-upgrade-only reading fits the key, but execute and executeBatch accept a direct call from the owner (line 195) and upgradeToAndCall needs the owner or the account (line 89). An owner with real code keeps every act by direct call (a frame transaction under EIP-8141), so this is a lost signed shortcut, as on the registry's other SimpleAccount cards.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a rotate-signer reading: no function writes owner after initialize (lines 184-191); only an upgrade changes the logic, and the owner can call it directly.
- Ruled out: a locked balance: the owner's direct execute moves the 0.104 ETH the account holds and withdrawDepositTo moves its 0.0107 ETH EntryPoint deposit.
- Ruled out: a dormant path: the owner 0xae8f94d4 has no code and nonce 26, and the account's own nonce counter is 1.
- Ruled out: an implementation-only address: this proxy is initialized with its own owner; the implementation 0x27e29ab8 itself was settled not affected in this lane. The study counts 18 addresses in this code family and names this proxy the richest (0.104 ETH); the other proxies are not listed in this dossier and their implementation slots were not read here.
- Ruled out: a rated issue: OpenZeppelin's recover forwards all gas, and the dossier lists no replay of this code.
- Covered by the amended text: the signer can be its own bundler: the account's entry point 0x4e1e998d... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
