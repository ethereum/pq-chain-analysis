---
id: tradeexecutor-589d6446-rotate-signer-before-migrating
format: 2
title: Dhow trades stop if the backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  name: TradeExecutor
  project: dhow
  code: verified
  code_url: https://etherscan.io/address/0x589d6446bc4586c6d904f62ed53e137919398f39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend signer with setBackendSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: buysig
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 83
  has: if (ECDSA.recover(_hashBuy(params), sig) != backendSigner) revert InvalidSignature();
  says: a buy reverts unless the quote recovers to backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: sellsig
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 97
  has: if (ECDSA.recover(_hashSell(params), sig) != backendSigner) revert InvalidSignature();
  says: a sell reverts unless the quote recovers to backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: buycaller
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 80
  has: if (msg.sender != params.user)
  says: only the user named in the quote can submit it
  for:
  - what
- id: buyact
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  lines:
  - 86
  - 87
  has: IDhowUSD(dhowUSD).burn(params.user, params.dUSDCost);
  says: a buy burns the user's dUSD and mints equity shares
  for:
  - what
- id: sellact
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  lines:
  - 100
  - 101
  has: IDhowUSD(dhowUSD).mintTradePayout(params.user, params.dUSDPayout);
  says: a sell burns shares and mints dUSD to the user
  for:
  - what
- id: domain
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 72
  has: EIP712("Dhow", "1")
  says: the contract signs quotes under the Dhow name
  for:
  - project
  - what
- id: ozrecover
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - justification
  - what
- id: ozzero
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error
  for:
  - justification
  - what
- id: ozrevert
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - justification
  - what
- id: setter
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 108
  has: backendSigner = newSigner;
  says: setBackendSigner replaces the backend signer
  for:
  - action
  - evidence-1
  - justification
- id: setterowner
  source: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  file: contracts/TradeExecutor.sol
  line: 106
  has: function setBackendSigner(address newSigner) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  fn: owner()(address)
  is: '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  is: 78
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  fn: backendSigner()(address)
  is: '0x60e19fb1013f8a1b6859bfe5711e1b55e2fc3d00'
  says: the backend signer is set at the block
  for:
  - action
  - what
- id: signercode
  code: '0x60e19fb1013f8a1b6859bfe5711e1b55e2fc3d00'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the backend signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: paused
  call: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  fn: paused()(bool)
  is: 'false'
  says: trading is not paused at the block
  for:
  - notes
- id: dusd
  call: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  fn: dhowUSD()(address)
  is: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  says: the dUSD token this contract burns and mints
  for:
  - notes
- id: vault
  call: '0x589d6446bc4586c6d904f62ed53e137919398f39'
  fn: equityVault()(address)
  is: '0x71f24ece2b8952711ddcd12e8c6d803f4203d076'
  says: the equity vault this contract mints from
  for:
  - notes
- id: dusdsupply
  call: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no dUSD exists at the block
  for:
  - what
- id: tickers
  call: '0x71f24ece2b8952711ddcd12e8c6d803f4203d076'
  data: '0xd5a3a75d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault's tickerCount() reads zero
  for:
  - what
- id: burnrole
  call: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0x589d6446bc4586c6d904f62ed53e137919398f39'
  is: 'true'
  says: TradeExecutor holds BURNER_ROLE on dUSD
  for:
  - notes
- id: mintrole
  call: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x589d6446bc4586c6d904f62ed53e137919398f39'
  is: 'true'
  says: TradeExecutor holds MINTER_ROLE on dUSD
  for:
  - notes
- id: vaultrole
  call: '0x71f24ece2b8952711ddcd12e8c6d803f4203d076'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x589d6446bc4586c6d904f62ed53e137919398f39'
  is: 'true'
  says: TradeExecutor holds MINTER_ROLE on the vault
  for:
  - notes
- id: ownermint
  call: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  is: 'true'
  says: the owner holds MINTER_ROLE on dUSD
  for:
  - notes
- id: owneradmin
  call: '0x71f24ece2b8952711ddcd12e8c6d803f4203d076'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  is: 'true'
  says: the owner holds DEFAULT_ADMIN_ROLE on the vault
  for:
  - notes
- id: ownerburn
  call: '0x186e1c1999e53515f755e36d9d179118f9e4c5c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  is: 'true'
  says: the owner holds BURNER_ROLE on dUSD
  for:
  - notes
- id: execadmin
  call: '0x71f24ece2b8952711ddcd12e8c6d803f4203d076'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x589d6446bc4586c6d904f62ed53e137919398f39'
  is: 'true'
  says: TradeExecutor holds DEFAULT_ADMIN_ROLE on the vault
  for:
  - notes
- id: ownercode
  code: '0x635dcc624e56e4d33aba1eef25c148f97c9727b6'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x589d6446bc4586c6d904f62ed53e137919398f39'
  is: '0'
  says: TradeExecutor holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-589d6446, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dhow TradeExecutor 0x589d: buys and sells run only when OpenZeppelin ECDSA 5.6 recovers the stored
    backendSigner (EIP-7702-delegated, recovers today); a zero recovery reverts. The owner 0x635d (nonce 78) can
    setBackendSigner. Not paused; dUSD supply 0 and tickerCount 0 (dormant), whose empty. INFORMATIONAL PQ-17, liveness.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: TradeExecutor.sol:83,97 require the backend signature; 106-109 allow owner rotation. Pinned checks establish delegation, roles and dormant trading; no duplicate exists."
  claims: "8ba111c25091031936bd7bedef9ead3683338575db809f780d357abaf98072ff"
related: []
---

## What happens

Dhow's TradeExecutor lets a user buy or sell equity shares for dUSD only with a quote signed by one stored backend signer key. If that key's account takes real code, every trade reverts; an EIP-7702 delegation keeps working. At the block no dUSD exists and the vault lists no tickers.

## Evidence

- [executeBuy and executeSell](https://etherscan.io/address/0x589d6446bc4586c6d904f62ed53e137919398f39#code) revert unless ECDSA recovers the stored backendSigner; the owner can replace it with setBackendSigner.

## Reviewer notes

### Mechanism

executeBuy (TradeExecutor.sol 79-90) and executeSell (93-104) require msg.sender to be params.user, an unexpired quote and the user's next nonce, then recover the EIP-712 signature with OpenZeppelin ECDSA 5.6 and revert InvalidSignature unless it equals backendSigner (lines 83, 97). ECDSA.recover calls ecrecover (ECDSA.sol 190) and reverts ECDSAInvalidSignature on a zero result (191-192, 277), so under EIP-8151 a backend signer with real code makes every trade revert. A buy burns the user's dUSD and mints vault shares; a sell burns shares and mints dUSD. setBackendSigner (106-109, onlyOwner) replaces the key. At the block: not paused; backendSigner 0x60e1...3d00 is an EIP-7702 delegation (to 0x63c0...e32b), which still recovers; owner 0x635d...27b6 (also a delegation, nonce 78) holds MINTER_ROLE and BURNER_ROLE on dUSD and DEFAULT_ADMIN_ROLE on the vault; TradeExecutor holds BURNER_ROLE and MINTER_ROLE on dUSD and MINTER_ROLE and DEFAULT_ADMIN_ROLE on the vault; dUSD supply is zero, the vault's tickerCount reads zero and TradeExecutor holds no ETH. The owner can start trading by minting dUSD and listing tickers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: executeBuy and executeSell have none (lines 83, 97), only ECDSA recovery.
- Ruled out: path closed for good: the contract is not paused, the signer is set, it holds BURNER_ROLE and MINTER_ROLE on dUSD and MINTER_ROLE on the vault, and the owner is a live account that can mint dUSD and administers the vault, so the path is dormant, not closed.
- Ruled out: a direct path for the signer: the backend key cannot trade itself, since msg.sender must be the user (line 80); the owner's own minting on dUSD and the vault is a different act, not a user trading on a signed quote.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount, and the signer's EIP-7702 delegation still recovers.
- Ruled out: copies: the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
