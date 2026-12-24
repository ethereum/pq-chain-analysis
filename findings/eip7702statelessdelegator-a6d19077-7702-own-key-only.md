---
id: eip7702statelessdelegator-a6d19077-7702-own-key-only
format: 2
title: Account's funds lock if it takes its 7702 wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation keeps it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6d19077fde9431c4733553888a44066745c2f61'
  name: EIP7702StatelessDeleGator
  code: bytecode
  code_url: https://etherscan.io/address/0xa6d19077fde9431c4733553888a44066745c2f61#code
  copies: 167
  family: '0x4b9b044dcb4a51e96e4701305e27d4bc599f92bf4c4cd2955f1a70a94203c22b'
value:
  usd: 392
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move the funds out, before giving this account real code: the logic trusts
  no other key.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa6d19077fde9431c4733553888a44066745c2f61'
  is: delegation
  target: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  says: the account's code is an EIP-7702 delegation to the stateless wallet logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xa6d19077fde9431c4733553888a44066745c2f61'
  is: 3
  says: 'the account has a nonce of 3: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: name
  call: '0xa6d19077fde9431c4733553888a44066745c2f61'
  fn: NAME()(string)
  is: EIP7702StatelessDeleGator
  says: the logic the account runs names itself EIP7702StatelessDeleGator
  for:
  - name
  - what
- id: cmp
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: 5b6001600160a01b031630146112b1576001600160e01b031990565b630b135d3f60e11b
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals ADDRESS, the account
    itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: 60015afa
  says: the signer is recovered with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
- id: selfgate
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: '30330361'
  says: the execute, redeem and delegation functions revert unless the caller is the account itself
  for:
  - action
  - what
- id: mgrgate
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: 7f00000000000000000000000000000000f3c6609110f3a0682ae7d9c4b9dbb85f6001600160a01b0316330361055f
  says: executeFromExecutor runs only when the caller is the constant DelegationManager
  for:
  - what
- id: mgr1271
  bytecode: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  has: 630b135d3f60e11b
  says: the DelegationManager builds the ERC-1271 isValidSignature call to ask a delegator with code
  for:
  - what
- id: other
  call: '0xa6d19077fde9431c4733553888a44066745c2f61'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid signature by another key (private key 1) is answered as invalid
  for:
  - evidence-2
  - what
- id: nouop4337
  selector: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 user-operation entry
  for:
  - what
- id: nouop06
  selector: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 user-operation entry
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa6d19077fde9431c4733553888a44066745c2f61'
  is: '128402216495322458'
  says: the account holds 0.128 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa6d19077fde9431c4733553888a44066745c2f61'
  is: '159999424'
  says: the account holds 159.999424 USDT
  for:
  - evidence-3
- id: replay
  replay: '0xce2bf56ed1d68a29ce22f5f41f0a8f949778c8612514828d0aa48875dee191d1'
  run: eip8151
  ok: true
  says: a real transaction of another account running this logic succeeds under EIP-8151 alone
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6d19077, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A live EIP-7702 account (0.128 ETH, 160 USDT) whose delegated wallet logic (unverified, EIP7702StatelessDeleGator)
    accepts only signatures that recover to the account itself, through the account or its delegation manager; no
    ERC-4337 entry. Taken as real code, it would lock the funds; the delegation keeps working. PQ-20, INFORMATIONAL,
    candidate on bytecode evidence. The refuter checked every executing entry and the author''s test signature offline
    and agreed; no correction.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: 7702 delegation to stateless logic, isValidSignature only accepts recovered==ADDRESS (cmp, other=0xffffffff), self/manager-only gates, no validateUserOp; fits PQ-20."
  claims: "328709ab031c0d11f2ed0f7acbc7f7361f1a8c9f887028b6650dd11130306586"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic's code answers a signature check as valid only when the signer recovers to the account itself. All 16 checks re-ran ok on the node at block 26,438,999."
  claims: "f521cd4d9a8dbb4f0c5c779444d23bb421f5bb880132e28fe8b856d1ea41717b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 167, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "31770a23c40418c036ffb385dd8717a427e4d872089dd2f49548498d2f2e0b17"
related: []
---

## What happens

This account runs a stateless wallet logic through an EIP-7702 delegation, which keeps working. The logic accepts only signatures by the account's own key, and runs calls only for the account or its delegation manager. As real code its key stops counting and it cannot send: funds lock.

## Evidence

- The [logic's code](https://etherscan.io/address/0x00000000228a69a77a83bba0d354505b8d17dc65#code) answers a signature check as valid only when the signer recovers to the account itself.
- Through [the account](https://etherscan.io/address/0xa6d19077fde9431c4733553888a44066745c2f61), a valid signature by another key is refused.
- The [account](https://etherscan.io/address/0xa6d19077fde9431c4733553888a44066745c2f61) delegates to this logic, has a nonce of 3, and holds 0.128 ETH and 160 USDT.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 3) whose code is the EIP-7702 indicator to 0x00000000228a69a77a83bba0d354505b8d17dc65 (unverified, 5,701 bytes; NAME() returns EIP7702StatelessDeleGator, VERSION 1.0.0). The logic has no SLOAD or SSTORE opcode: it keeps no key. isValidSignature (0x1626ba7e) recovers the signer with the ecrecover precompile (all gas forwarded, PUSH1 1 GAS STATICCALL at 0x15da) and returns the magic value only if the recovered address equals ADDRESS (bytes at 0x1296), else 0xffffffff. execute, redeemDelegations, enableDelegation, disableDelegation and the transfer helper all require CALLER == ADDRESS (five ADDRESS CALLER SUB gates); executeFromExecutor (0xd691c964) requires CALLER == the constant DelegationManager 0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f (DelegationManager 1.3.0), which asks a delegator with code through ERC-1271 (0x0b135d3f<<1 in its code) before it redeems. There is no validateUserOp. So the account acts by sending its own transactions or through delegations it signed. If the account took this logic as real code, ecrecover would return nothing for its own key, so isValidSignature and every delegation fail, and EIP-3607 stops it sending, so no gate opens.

### Checks

- Header facts: this address alone, at block 26,438,999; 167 accounts delegate to this code.
- Ruled out: another key: the logic has no storage reads or writes and compares the recovered signer only with ADDRESS; a valid signature by private key 1 returns 0xffffffff through the account.
- Ruled out: an ERC-4337 path: neither validateUserOp selector (0x19822f7c, 0x3a871cdd) is in the logic.
- Ruled out: signature-rechecked: delegates who hold a delegation signed by this account redeem it later through the DelegationManager, but the account can already disable any delegation itself (disableDelegation, self-call) without migrating, so it is a notice.
- Ruled out: breaks-by-itself: the precompile gets all gas; the family's replay 0xce2bf56e (another account of this code) succeeds under EIP-8151 alone.
- Ruled out: unused-implementation: this is a live account (nonce 3, holds 0.128 ETH and 160 USDT), not the logic; 184 other addresses run this logic and are their own rows.
- Ruled out: project: the DelegationManager reports DelegationManager 1.3.0 but is not shown to be a known team's deployment, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 185 -> 167, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
