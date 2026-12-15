---
id: erc20impl-d5f1c79d-signed-shortcut-lost
format: 2
title: Wrapped Filecoin (eFIL) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  name: ERC20Impl
  project: gemini
  code: verified
  code_url: https://etherscan.io/address/0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell eFIL holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: proxy-impl
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: erc20Impl()(address)
  is: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  says: the token's entry point runs this contract as its implementation
  for:
  - what
- id: store-impl
  call: '0xa17254482b5d4abd55433ce4ecdff21932fcc6f2'
  fn: erc20Impl()(address)
  is: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  says: the store of allowances and nonces accepts writes only from this code
  for:
  - notes
- id: token-name
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: name()(string)
  is: Ethereum Wrapped Filecoin
  says: the token is Ethereum Wrapped Filecoin (eFIL)
  for:
  - what
- id: permit-ecrecover
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  line: 213
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers each signature with the precompile's ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  line: 214
  has: require(signer == owner, "invalid signature");
  says: the recovered address must equal the owner named in the call, and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: permit-zero
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  line: 191
  has: require(owner != address(0x0), "zero address");
  says: a zero owner is refused, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  line: 216
  has: _approve(owner, spender, value);
  says: a valid permit sets that owner's allowance for the spender
  for:
  - notes
- id: proxy-permit
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Proxy.sol
  lines:
  - 152
  - 153
  has: erc20Impl.permit(owner, spender, value, deadline, v, r, s);
  says: the token's permit at the proxy forwards to this code
  for:
  - what
- id: approve-entry
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Proxy.sol
  lines:
  - 112
  - 113
  has: erc20Impl.approveWithSender(msg.sender, _spender, _value);
  says: the token's approve sends the caller's own address as the owner, with no signature
  for:
  - action
  - justification
  - what
- id: approve-impl
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  lines:
  - 117
  - 126
  has: _approve(_sender, _spender, _value);
  says: the implementation writes the caller's own allowance
  for:
  - notes
- id: permit-ok
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '27'
  - '0x597583c16d0bb5b4b665954bdd2e5c8da2de501542a16bfe1927d071ed350533'
  - '0x15178539c887e7a549bc233298df143d08515592e5e09c5ef91d2647b58668ea'
  is: ''
  says: a permit signed by an owner without code goes through at the block (attempted here)
  for:
  - evidence-3
- id: permit-code-ok
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '27'
  - '0x597583c16d0bb5b4b665954bdd2e5c8da2de501542a16bfe1927d071ed350533'
  - '0x15178539c887e7a549bc233298df143d08515592e5e09c5ef91d2647b58668ea'
  is: ''
  override:
    '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936':
      code: '0x00'
  says: 'on today''s chain the same permit also succeeds with real code at the owner: this code itself never refuses
    code there'
  for:
  - justification
- id: permit-code-stub
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x597583c16d0bb5b4b665954bdd2e5c8da2de501542a16bfe1927d071ed350533'
  - '0x15178539c887e7a549bc233298df143d08515592e5e09c5ef91d2647b58668ea'
  reverts: true
  override:
    '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: even with code at the owner that answers the ERC-1271 magic, a wrong signature gets the same plain ECDSA
    refusal
  for:
  - what
- id: approve-code
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936'
  is: 'true'
  override:
    '0xddebea50ca72bc7d5f3f397ba4fd9dad6e5a0936':
      code: '0x00'
  says: a holder whose account has real code can still approve directly (attempted here)
  for:
  - action
  - evidence-3
  - what
- id: supply
  call: '0x4b7ee45f30767f36f06f79b32bf1fca6f726deda'
  fn: totalSupply()(uint256)
  is: '18725660960286084080940'
  says: 18,725.66 eFIL are outstanding at the block, so holders exist
  for:
  - notes
- id: permit-used
  call: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  fn: nonces(address)(uint256)
  args:
  - '0x858b96e940468318cd9166e8c9a96cbf81ca52df'
  is: '1'
  says: 'the trader of the one recorded recovery has a permit nonce of 1: a permit through this code succeeded'
  for:
  - evidence-2
- id: permit-used-tx
  tx: '0xa42d82a1205163938d98f8b5c06f1a01ec63cee4217706d2777c0692ba870b96'
  to: '0xdef171fe48cf0115b1d80b88dc8eab59176fee57'
  ok: true
  says: that 2022 transaction, a trade fill through this token, succeeded
  for:
  - evidence-2
- id: no-1271
  selector: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: this code holds no ERC-1271 entry point for a migrated account's signature
  for:
  - what
- id: no-1271-legacy
  selector: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: this code holds no legacy ERC-1271 selector either
  for:
  - notes
- id: team
  source: '0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2'
  file: ERC20Impl.sol
  line: 2
  has: Copyright (c) 2020 Gemini Trust Company LLC
  says: the verified source of this code names Gemini Trust Company as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5f1c79d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gemini Wrapped Filecoin (eFIL) ERC20 implementation: a holder approves a spender by a signed permit
    or a direct approve, and permit''s recovery never asks the holder''s account. INFORMATIONAL PQ-19 migration
    notice (re-rated from the bulk LOW): a holder loses only permit, and only by moving its own account to real
    code; approve still works and an EIP-7702 delegation keeps permit. The signed path is live — a permit attempt
    succeeds at the block and the one recovery on record (2022 trade fill) has permit nonce 1; the implementation
    holds $0 (whose empty), the proxy and the store list it as their implementation, and 18,725.66 eFIL are outstanding,
    with the proxy''s custodian able to re-point the system while this code is fixed (fix: approve directly or keep
    the delegation). No corrections: author and refuter agree, and the card carries the ruling''s attempts as checks
    — the refuter re-ran permit with a 7702 designator at the owner (succeeds), permit with ERC-1271-answering stub
    at the owner and a wrong signature (still reverts), direct approve from a delegation-coded account (true), and
    the on-chain symbol eFIL.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The system reads pin the chain: the proxy lists this address as its erc20Impl, the store accepts writes only from it, and permit forwards from the proxy with the recovery-equals-owner require. The ruling's attempts are executed at the user-facing proxy: a permit succeeds, the same permit succeeds with real code at the owner (so only the precompile change refuses it), a wrong signature with ERC-1271-answering code still reverts, and approve with code at the holder returns true. Live use is proven by the 2022 trader's nonce 1 and the succeeded tx; supply matches the header re-read."
  claims: "6477eb85c7c19cef5701292ab46b52e3530a118b4cfc0cefbf29ec5c0c8a47eb"
related: []
---

## What happens

The Gemini Wrapped Filecoin token (eFIL) lets a holder approve a spender by a signed permit or a direct approve. A holder whose account takes real code loses permit: the recovery returns nothing, the account's code is never asked. A direct approve still works; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2#code) recovers each signature with the precompile and requires it to equal the owner named in the call.
- Permit has been used: [a 2022 trade](https://etherscan.io/tx/0xa42d82a1205163938d98f8b5c06f1a01ec63cee4217706d2777c0692ba870b96) filled through this token; that trader's permit nonce is 1.
- [Attempted at the block](https://etherscan.io/address/0x4b7ee45f30767f36f06f79b32bf1fca6f726deda#code): a permit from an owner without code succeeds; with real code there, approve still returns true.

## Reviewer notes

### Mechanism

Users call the token at the ERC20Proxy, which forwards permit to this implementation (ERC20Proxy.sol lines 152-153) and approve to approveWithSender with msg.sender as the owner (lines 112-113). permit (ERC20Impl.sol lines 190-216) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce taken from the store (getNonceAndIncrement), and requires ecrecover(hash, v, r, s) to equal the owner named in the call before setting that owner's allowance in the store. The domain separator was built once at deployment from the proxy's name, version '1', the chain id and the proxy's address; DOMAIN_SEPARATOR() reads the same value on the proxy and on this address. permit has no onlyProxy guard, so it also runs when called on this address directly; approve needs no signature at all. Under EIP-8151 the recovery returns nothing for an owner whose account takes real code, so permit reverts for that holder ('invalid signature'); an EIP-7702 delegation still recovers. The token's system has one recovery, permit's; the proxy's code calls none. State at block 26,438,999: the proxy lists this address as its erc20Impl and the store accepts writes only from it, 18,725.66 eFIL are outstanding, the one signature recovery on record is a 2022 trade fill whose trader's permit nonce is 1, and a permit attempt at the block succeeds. The proxy's custodian can install a different implementation (confirmImplChange), but this address's own code is fixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover (ERC20Impl.sol line 213), neither ERC-1271 selector is in this code, and a wrong signature still reverts with code at the owner that answers the ERC-1271 magic value.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all remaining gas; no constant gas amount appears in the code.
- Ruled out: a pause or any other blocker on the two paths: permit and approve check none, and the permit attempt at the block succeeds.
- Ruled out: the one recovery on record being noise: its transaction is a successful trade fill that moved eFIL through the proxy, and the recovered trader's permit nonce is 1 at the block, so a permit through this code succeeded.
- Ruled out: the copied row's claim that the holder can call approve itself: approve really needs no signature; attempted with code at the caller and it returns true.
- Ruled out: a second recovery in the token's system: the implementation has exactly one ecrecover, permit's, and the proxy's code has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
