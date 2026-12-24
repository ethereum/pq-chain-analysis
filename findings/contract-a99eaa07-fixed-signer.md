---
id: contract-a99eaa07-fixed-signer
format: 2
title: Uniswap deposit helper stops if its fixed signing key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  code: bytecode
  code_url: https://etherscan.io/address/0xa99eaa07147888c737554e91d412cc5a1dcf45f3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the fixed signing key free of real code, or move deposits to a new contract with a replaceable signer
  before it migrates.
evidence_level: bytecode
checks:
- id: const-key
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 7355d8cbfc09907914f271d472ea5597a19d792bd273ffffffffffffffffffffffffffffffffffffffff166111da8286868080601f016020809104026020016040519081016040528093929190818152602001838380828437600081840152601f19601f8201169050808301925050505050505061172e565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the constant key 0x55d8cbfc09907914f271d472ea5597a19d792bd2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 60006001878787876040516000815260200160405260405161281594939291906143a9565b6020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: fail-revert
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 5054443a2050524f43454544494e47
  says: 'the revert text PTD: PROCEEDING that a deposit gives when the check fails'
  for:
  - evidence-1
  - what
- id: gate-eth
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 83898888886110d0565b6107b257
  says: the ETH deposit function calls the signature check and reverts unless it passes
  for:
  - what
- id: gate-token
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 5b6109678587868a8787876110d0565b6109a657
  says: the token deposit function calls the signature check and reverts unless it passes
  for:
  - what
- id: weth-in
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 7f000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc273ffffffffffffffffffffffffffffffffffffffff1663d0e30db0
  says: the ETH deposit wraps the ETH sent into WETH
  for:
  - what
- id: token-in
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 6109de8633308761152156
  says: the token deposit pulls tokens from the caller to this contract
  for:
  - what
- id: swap
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 7f000000000000000000000000e592427a0aece92de3edee1f18e0157c0586156473ffffffffffffffffffffffffffffffffffffffff1663414bf389
  says: deposits swap through the Uniswap V3 SwapRouter (exactInputSingle)
  for:
  - what
- id: mint-to-company
  bytecode: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  has: 600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020014281525090507f000000000000000000000000c36442b4a4522e871399cd717abdd847ab11fe8873ffffffffffffffffffffffffffffffffffffffff166388316456
  says: the Uniswap V3 position is minted with the address in storage slot 2 as recipient
  for:
  - what
- id: company
  call: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  fn: company()(address)
  is: '0x52845420d47977662b4010a9af79f5ad9e51a5a6'
  says: the company address, which receives the positions, is set
  for:
  - what
- id: no-proxy
  storage: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xa99eaa07147888c737554e91d412cc5a1dcf45f3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: key-code
  code: '0x55d8cbfc09907914f271d472ea5597a19d792bd2'
  is: empty
  says: the fixed key's account has no code
  for:
  - evidence-3
- id: key-nonce
  nonce: '0x55d8cbfc09907914f271d472ea5597a19d792bd2'
  is: 0
  says: the fixed key's account has sent no transaction
  for:
  - evidence-3
- id: "who-sends"
  tx: "0xa28af3c0488afca0bcc355d8c08a5777c27829a9f87db606bafa79fe1067cd03"
  to: "0xa99eaa07147888c737554e91d412cc5a1dcf45f3"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-a99eaa07, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V3 deposit helper: both deposit functions need a short-lived signature naming
    the caller from the fixed key 0x55d8cbfc..., with no setter, proxy or ERC-1271. PQ-17 notice, INFORMATIONAL
    from MEDIUM. The old row''s ERC20/bridge description was other code. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both deposit functions call the check against constant 0x55d8cbfc; no proxy, upgrade or setter"
  claims: "9a6c88e54525c0772259fbbee2b7ae22503c8f5cf10099b21c477ccffcc82fd9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositors hold the key's signature and lose the deposit; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "08826abd7342a29ca00f70c80e1b66ba709e910849f6ff9eb982f57c7b05e5f5"
related: []
---

## What happens

It swaps a user's ETH or tokens on Uniswap V3 into a liquidity position for its company address, but only with a signature from one key fixed in its code. If that key's account takes real code, every deposit is refused. Depositors cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xa99eaa07147888c737554e91d412cc5a1dcf45f3#code) compares the address recovered from the deposit signature with a constant key and reverts when they differ.
- The [contract](https://etherscan.io/address/0xa99eaa07147888c737554e91d412cc5a1dcf45f3#code) is not a proxy and has no upgrade function, so the key in its code cannot change.
- The [fixed key's account](https://etherscan.io/address/0x55d8cbfc09907914f271d472ea5597a19d792bd2) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Two deposit functions (selectors 0x677f9203, payable, wraps ETH into WETH; 0x8091c271, pulls a token from the caller with transferFrom) first require that an id was not used before (PTD: HAS BEEN USED), then call one internal check (0x10d0). It reverts with PTD : TIMEOUT if block.timestamp minus a signed timestamp exceeds storage slot 5 (120 seconds), hashes abi.encodePacked(this, the deposit arguments, msg.sender), applies the Ethereum Signed Message prefix, recovers with OpenZeppelin ECDSA (ecrecover precompile, all gas forwarded) and compares with the constant 0x55d8cbfc09907914f271d472ea5597a19d792bd2. On a mismatch the deposit reverts with PTD: PROCEEDING. On a match it swaps through the Uniswap V3 SwapRouter (exactInputSingle) and mints or increases a position on the NonfungiblePositionManager with recipient storage slot 2 (company(), 0x52845420d47977662b4010a9af79f5ad9e51a5a6, which has the admin role and holds one position NFT); leftovers go to the same address. The key is a PUSH20 in runtime code; the contract has no delegatecall proxy slot and no upgrade function, so no function can replace it. Amended text: depositors send the key's signature and lose the deposit when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the code.
- Ruled out: a direct path for the same act: both deposit functions call the same signature check (call sites at 0x076f and 0x0963); reclaimToken, reclaimEther and recoverTokens are role-gated and only move tokens out, they do not deposit.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all remaining gas (GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused implementation: the address is not behind a proxy and was initialized (company and the 120-second window are set in storage).
- Ruled out: funds held: the contract holds no ETH and no WETH at the block; deposits pass through in one transaction.

### Questions

- Who holds the fixed key 0x55d8cbfc09907914f271d472ea5597a19d792bd2, and is the deposit service still used? The key has sent no transaction, and the code is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
