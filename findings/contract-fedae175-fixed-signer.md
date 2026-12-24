---
id: contract-fedae175-fixed-signer
format: 2
title: Deposit signer fixed in code stops working if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  code: bytecode
  code_url: https://etherscan.io/address/0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a0be429c7ec139c015f650010ca409f4c239d6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while signed deposits are wanted, or deploy a new contract
  with a new key.
evidence_level: bytecode
checks:
- id: key
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 7355d8cbfc09907914f271d472ea5597a19d792bd273ffffffffffffffffffffffffffffffffffffffff16
  says: the signature check compares the recovered address with the constant 0x55d8cbfc09907914f271d472ea5597a19d792bd2
    written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the checked hash carries the Ethereum signed-message prefix, recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: used
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 5054443a20484153204245454e2055534544
  says: a deposit id already used is refused
  for:
  - what
- id: proceeding
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 5054443a2050524f43454544494e47
  says: a deposit whose signature does not match is refused
  for:
  - what
- id: mint
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: '6388316456'
  says: the deposit mints a Uniswap V3 liquidity position
  for:
  - what
- id: no-proxy
  storage: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: key-code
  code: '0x55d8cbfc09907914f271d472ea5597a19d792bd2'
  is: empty
  says: the key's account holds no code
  for:
  - action
  - evidence-2
- id: key-nonce
  nonce: '0x55d8cbfc09907914f271d472ea5597a19d792bd2'
  is: 0
  says: the key's account has sent no transaction
  for:
  - action
  - evidence-2
- id: weth-const
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 7f000000000000000000000000b4fbf271143f4fbf7b91a5ded31805e42b2208d6
  says: the code uses 0xb4fbf271143f4fbf7b91a5ded31805e42b2208d6 as wrapped ether
  for:
  - evidence-3
  - what
- id: weth-deposit
  bytecode: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  has: 63d0e30db0826040518263ffffffff1660e01b81526004016000604051808303818588803b15801561087c57
  says: the ETH deposit calls deposit() on that address after checking that it has code, and reverts otherwise
  for:
  - evidence-3
  - what
- id: weth-empty
  code: '0xb4fbf271143f4fbf7b91a5ded31805e42b2208d6'
  is: empty
  says: that wrapped-ether address has no code on mainnet, so the call reverts
  for:
  - evidence-3
  - what
- id: admin
  call: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6a0be429c7ec139c015f650010ca409f4c239d6e'
  is: true
  says: 0x6a0be429c7ec139c015f650010ca409f4c239d6e holds the default admin role
  for:
  - admin
- id: company
  call: '0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33'
  fn: company()(address)
  is: '0x6a0be429c7ec139c015f650010ca409f4c239d6e'
  says: company() returns 0x6a0be429c7ec139c015f650010ca409f4c239d6e, the account that holds the default admin role
  for:
  - admin
- id: "who-sends"
  call: "0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33"
  data: "0x677f9203000000000000000000000000000000000000000000000000033341005a19e43400000000000000000000000088e6a0c2ddd26feeb64f039a2c41296fcb3f5640000000000000000000000000000000000000000000000000000000006466df15000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413e39b1b7910901834c833940cd01ff5ed9a90cfd886c162ffe24484edcb94720443ae9e0dcf6836028b2f3eb422ed2119f0f8dd168f9645ef58cc1966cc63fda1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "PTD : TIMEOUT"
  says: "any account can send the signed deposit: a plain one with an old signature is stopped by its time limit, not by who it is"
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
- who: r-fedae175, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V3 zap: both deposits accept only a signature recovered (all gas) to the fixed
    key 0x55d8...2bd2 (no code, nonce 0), no setter, no upgrade, no ERC-1271. The ETH deposit already reverts (its
    WETH constant is Goerli''s, no code on mainnet); the token deposit is open (used-id check, 120-second window).
    Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Uniswap V3 zap: both deposits accept only a signature recovered (all gas) to the fixed key 0x55d8...2bd2 (no code, nonce 0), no setter, no upgrade, no ERC-1271. The ETH deposit already r..."
  claims: "d1d6c7342df9488c7c9946fee8861baaadc1db9e35eb6f75da2db624b5c2a07d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositors hold the key's signature and lose the deposit; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0883b66fb45cd5b0409daad4b33f402e8b45e548fdbde485a0836b4b373ca38a"
related: []
---

## What happens

Deposits here need a signature from one key fixed in the code; the tokens are then swapped and added as Uniswap liquidity. If that key's account takes real code, signed deposits stop. Depositors cannot make it vouch. The ETH deposit already reverts: its wrapped-ether address has no code.

## Evidence

- The [deployed code](https://etherscan.io/address/0xfedae1753ad53a0ef07b8cc7403e334b3ffaad33#code) compares the recovered signer with the constant 0x55d8cbfc09907914f271d472ea5597a19d792bd2.
- The [key's account](https://etherscan.io/address/0x55d8cbfc09907914f271d472ea5597a19d792bd2) holds no code and has sent no transaction.
- The wrapped-ether address in the code, [0xb4fbf271…](https://etherscan.io/address/0xb4fbf271143f4fbf7b91a5ded31805e42b2208d6), has no code on mainnet, so the ETH deposit reverts.

## Reviewer notes

### Mechanism

Two deposit functions (selectors 0x677f9203, payable, and 0x8091c271) first require that a per-deposit id is unused (PTD: HAS BEEN USED), then call a check at 0x10ed: the deadline must be within slot 5 (120 s) of now (PTD : TIMEOUT); the code hashes abi.encodePacked of the caller, the arguments and this address, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (STATICCALL to 0x01 with all remaining gas, 0x2910) and returns recovered == PUSH20 0x55d8cbfc09907914f271d472ea5597a19d792bd2 (0x117f); false reverts PTD: PROCEEDING. The id is then marked used. The token path pulls the caller's tokens with transferFrom, swaps half on the Uniswap V3 router, then mints (or increases) a position on the NonfungiblePositionManager whose recipient is slot 2 (company, 0x6a0b...9d6e) and returns leftovers to the caller. The ETH path first calls deposit() on the immutable weth 0xb4fbf271...08d6, which has no code on mainnet, so the Solidity extcodesize check reverts. The key is an immediate in the runtime code; the contract has no proxy slot and no upgrade function, so no one can change it. Amended text: depositors send the key's signature and lose the deposit when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the recovered address is compared for equality with the constant and nothing else (0x117f-0x120e).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS STATICCALL at 0x290f), so nothing breaks with nobody migrating.
- Ruled out: a direct path: both deposit functions call the same signature check; the role-gated reclaimToken, reclaimEther and recoverTokens only move out what the contract holds, which is nothing.
- Ruled out: locked funds: a deposit is atomic, leftovers go back to the caller, and the contract holds 0 ETH.
- Ruled out: a closed path: the token deposit is open and the key's account is presumed live (no code, nonce 0); only the ETH deposit is dead, because of the wrapped-ether address.

### Questions

- Has the token deposit ever been used? The deposit event (topic 0xebff6bc80466b2526377cee9248455738d6c9430d5079885ad7ae8e9b46c4523) from this address between block 17,178,768 (creation) and 26,438,999 needs a log scan wider than 2,000 blocks.
- Who holds the key 0x55d8cbfc09907914f271d472ea5597a19d792bd2? The code and chain do not say; whose money a deposit moves (the caller's tokens, put into positions minted to 0x6a0be429c7ec139c015f650010ca409f4c239d6e) is left unrated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
