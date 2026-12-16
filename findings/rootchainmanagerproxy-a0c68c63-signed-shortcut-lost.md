---
id: rootchainmanagerproxy-a0c68c63-signed-shortcut-lost
format: 2
title: 'Polygon PoS bridge: relayed deposits and exits stop for accounts with real code'
status: candidate
severity: INFORMATIONAL
justification: A user loses only the relayed deposit and exit paths by moving the account to real code; direct calls
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  name: RootChainManagerProxy
  project: polygon
  code: verified
  code_url: https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code
  proxy_of: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
value:
  usd: 36650
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users gasless deposits and exits stop once an account takes real code; direct calls keep working.
evidence_level: source
checks:
- id: impl
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: implementation()(address)
  is: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  says: the proxy delegates to this implementation at the block
  for:
  - proxy_of
- id: owner-call
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: proxyOwner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the proxy's owner getter answers this contract at the block
  for:
  - admin
- id: owner-slot
  storage: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  slot: '0x44f6e2e8884cba1236b7f22f351fa5d88b17292b7e0225ca47e5ecdf6055cdd6'
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the proxy's owner slot in storage holds the same owner (upgradeability from storage, not from the name)
  for:
  - admin
  - upgradeable
- id: owner-live
  code: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  is: contract
  says: the proxy owner is a contract with code
  for:
  - notes
- id: owner-sent
  nonce: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  min: 1
  says: the proxy owner has sent a transaction, so it can act
  for:
  - notes
- id: proxy-setter
  source: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  file: RootChainManagerProxy.sol
  lines:
  - 122
  - 133
  has: function updateImplementation(address _newProxyTo) public onlyProxyOwner {
  says: only the proxy owner can replace the implementation, through updateImplementation or updateAndCall
  for:
  - upgradeable
- id: meta-entry
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: NativeMetaTransaction.sol
  lines:
  - 39
  - 55
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed entry takes the user's address and signature and requires them to verify
  for:
  - evidence-1
  - what
- id: meta-recover
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: NativeMetaTransaction.sol
  lines:
  - 95
  - 111
  has: ecrecover(
  says: the verification recovers the signer with ecrecover and requires it to equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-relay
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: NativeMetaTransaction.sol
  lines:
  - 66
  - 72
  has: abi.encodePacked(functionSignature, userAddress)
  says: a passing signature relays the given function signature to the contract itself with the user's address appended
  for:
  - notes
- id: meta-exec
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x704E250f7f3F9FE0a59a4016FF8C7B355CB9663E'
  - '0x20379ee5'
  - '0x24ca142bec7b348da9710f6c0e3d3af2d2c2acc803174926d41617cb77f28bf4'
  - '0x61f664fdc435bc1b8acde233c883b79252e60550a2343e7ea5a7afa899f5e618'
  - 28
  is: '0xb5a4cc9a023bd6d02f117aaf6dbd3f253f1f6e35a8497712420cc482df3f73e7'
  says: a valid EIP-712 signature runs the relayed path at the block (read-only call; the inner call asks for the
    domain separator)
  for:
  - what
- id: no1271
  bytecode: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  has: '0x1626ba7e'
  absent: true
  says: 'the running code holds no ERC-1271 acceptance selector: the account is never asked to validate the signature
    itself'
  for:
  - notes
- id: deposit-direct
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  lines:
  - 278
  - 288
  has: function depositFor(
  says: 'depositFor reads no signature: the caller''s own call deposits directly'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exit-direct
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  lines:
  - 356
  - 431
  has: ITokenPredicate(predicateAddress).exitTokens(
  says: exit verifies a child-chain receipt, not a signature; it is the direct path back
  for:
  - evidence-2
  - justification
  - what
- id: exit-pays
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: ITokenPredicate.sol
  lines:
  - 24
  - 31
  has: unused for polygon predicates
  says: the predicate pays per the child burn log; the sender argument is kept for compatibility
  for:
  - notes
- id: deposit-locks
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  lines:
  - 326
  - 331
  has: ITokenPredicate(predicateAddress).lockTokens(
  says: a deposit passes the caller as depositor and the named user as receiver to the token predicate
  for:
  - what
  - whose
- id: usdt-gate
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: migrationStatus(address)(bool,bool,uint256)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is:
  - true
  - true
  - 75718152
  says: USDT's migration switch had deposits disabled at the block and exits stopped past child block 75718152
  for:
  - notes
- id: gate-scope
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  lines:
  - 442
  - 448
  has: require(rootToken == USDT_ADDRESS
  says: only USDT can be given a migration status, so the other tokens' deposits were not gated
  for:
  - notes
- id: team-source-matic
  source: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  file: RootChainManagerProxy.sol
  line: 62
  has: keccak256("matic.network.proxy.implementation")
  says: the proxy's verified source names the Matic network proxy slot
  for: [project]
- id: team-source-polygon
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: ITokenPredicate.sol
  line: 28
  has: unused for polygon predicates
  says: the implementation's verified source names polygon predicates
  for: [project]
- id: project
  ref: https://github.com/maticnetwork/pos-portal/blob/af782fb942993e6621cbc2a258d2a23a1b5ae2a8/scripts/pinning/pinned-contracts.json
  says: the team's own repository pins this address as the PoS bridge's root entry point (RootChainManagerProxy)
  for: [project]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a0c68c63, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Polygon PoS RootChainManager proxy (implementation 0xf0235dca, whose own row stays open in the
    pool): a relayed executeMetaTransaction recovers the user EIP-712 signature with ecrecover alone (no ERC-1271
    selector in the code) and runs the act for them, while the direct depositFor and exit read no signature; a fresh
    relayed call executed end to end at the block. PQ-19, INFORMATIONAL: a user whose account takes real code loses
    the gasless relayed deposits and exits, direct calls keep working, nothing is locked; the deposits held (6,650
    priced) are users funds, and only the proxy owner 0xcaf0aa76 can replace the implementation. Corrections: none
    from the refuter, which re-ran the acceptance and revert paths itself. A reader log read answered the usage
    question: the proxy MetaTransactionExecuted event shows no log in the 90 days to the block. The author question
    on who operates the proxy-owner contract stays open (it is a code-bearing contract that has sent one transaction),
    so the card stays a candidate.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy delegates to the verified RootChainManager implementation (implementation() and the storage owner slot agree), its relayed executeMetaTransaction recovers the user's EIP-712 signature with ecrecover and requires it to equal the named user, with no ERC-1271 acceptance in the 23,689-byte code, and a fresh valid relayed call executed end to end at the block; the direct depositFor and exit read no signature, and only the proxy owner (a code-bearing contract that has sent a transaction) can replace the implementation. A user loses only the gasless relayed paths by moving its own account to real code, so PQ-19 migration-notice INFORMATIONAL fits, with the deposited tokens ($36,650 priced) named as users' funds on the deposit-locks check. Nothing voids it: no other card covers this contract, the USDT-only migration gate is read from source and state, and the two open questions (relayed-path usage, the proxy owner's operators) are leads that keep the card a candidate."
  claims: "9ae907bd1174c5af7e27208591db9c4fdeea133891ff9bb5e41bcbf0caa71b50"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project polygon is backed by the verified proxy source's matic.network slot and Polygon's pinned-contracts file; the relayed-path and direct-call checks all hold at the block."
  claims: "37bf4c4c284f83988582ca6e5b147290ec995a6863b6c03dc7c24b64a2296051"
related: []
---

## What happens

Users deposit tokens into this bridge proxy; the tokens stay locked here. A relayed call (executeMetaTransaction) recovers the user's EIP-712 signature with ecrecover and runs the act for them. An account with real code stops being recovered, so the relayed path reverts; direct calls keep working.

## Evidence

- The relayed entry verifies the user's EIP-712 signature only with ecrecover ([verified source](https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code))
- depositFor and exit read no signature; a direct call from the account still deposits and exits ([verified source](https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code))

## Reviewer notes

### Mechanism

The proxy's fallback forwards every call to the implementation its getter names (delegatedFwd). In the implementation, executeMetaTransaction takes the user's address, a function signature and (r,s,v), reads the user's nonce and hashes MetaTransaction(uint256 nonce,address from,bytes functionSignature) with the EIP-712 domain stored at initialization; verify recovers the signer with ecrecover and requires it to equal the named user. On success the contract calls itself with that function signature and the user's address appended, and the message-sender override returns the appended address inside the inner frame, so the relayed frame acts as the user for any function: depositFor (the predicate locks the caller's tokens for the named user), exit (a receipt proof, no signature; the payout follows the child burn log, the sender argument being compatibility-only), depositEtherFor included. A direct call from the account itself needs no signature: the same override then returns the real caller. No other function reads a signature, and the running code holds no ERC-1271 acceptance. Under the change the recovery of an account with real code returns nothing, so the check fails and the user's relayed calls revert; an EIP-7702 delegation still recovers. Only the proxy owner can replace this code (the proxy's owner-gated updateImplementation and updateAndCall); no setter tunes the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the recovery: none; the running code holds no ERC-1271 acceptance selector, and the account is never asked to validate the signature itself (no1271, meta-recover).
- Ruled out: A second signed path: the verified source's only recover is the meta-transaction one; no permit-style or signed-order function exists in the implementation (meta-recover).
- Ruled out: The proxy itself recovers nothing: its fallback forwards every call to the implementation, and all source checks read the code that runs behind it (impl).
- Ruled out: USDT's migration switch had deposits disabled at the block (and exits past child block 75,718,152) by the team's own setting; only USDT can be switched, so the other tokens' deposits were not gated. That gate touches the direct and relayed paths alike, not the signature check (usdt-gate, gate-scope).
- Ruled out: No fixed-gas or replay claim: the recovery runs with the call's own gas, and no replay is cited (the dossier's scan is empty).

### Questions

- How often the relayed path was used before the block was not read here: the relayed-call event on this address needs a log read, which this row did not do.
- Who operates the proxy-owner contract was not established here; it is the only key that can change the code the checks read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
