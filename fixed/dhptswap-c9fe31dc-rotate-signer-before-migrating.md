---
id: dhptswap-c9fe31dc-rotate-signer-before-migrating
format: 2
title: DHPTSwap's oracle-signed trades stop if the oracle key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once the oracle's account takes real code; the owner, a live 3-of-5 Safe, can set a new
  oracle first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  name: DHPTSwap
  project: dhedge-dao
  code: verified
  code_url: https://etherscan.io/address/0xaeec326c2380c033b9cda839517d28059dea956c#code
  proxy_of: '0xaeec326c2380c033b9cda839517d28059dea956c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd7a83ff8c5f29a4c590bf00eea825abbd41abdef'
value:
  usd: 50
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new oracle with setOracle before the oracle key's account takes real code.
evidence_level: source
checks:
- id: team
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 12
  has: dHEDGE DAO - https://dhedge.org
  says: the verified source names dHEDGE DAO as the team
  for:
  - project
  - what
- id: buy
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 894
  has: function buyDHPT(address poolAddress, address stableCoin, uint256 stableCoinAmount) public
  says: buyDHPT buys a dHEDGE pool token with a stablecoin
  for:
  - what
- id: sell
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 852
  has: function sellDHPT(address poolAddress, uint256 dhptAmount, address stableCoin) public
  says: sellDHPT sells a dHEDGE pool token for a stablecoin
  for:
  - what
- id: oracle
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: oracle()(address)
  is: '0xD8D7Aa0C79e1CABa10CdC748C23fF1dF372AA465'
  says: the stored oracle key is 0xD8D7Aa0C
  for:
  - evidence-1
  - evidence-3
  - what
- id: oracle-code
  code: '0xd8d7aa0c79e1caba10cdc748c23ff1df372aa465'
  is: empty
  says: the oracle account has no code today
  for:
  - action
  - evidence-3
  - justification
- id: oracle-nonce
  nonce: '0xd8d7aa0c79e1caba10cdc748c23ff1df372aa465'
  is: 0
  says: the oracle key has never sent a transaction
  for:
  - notes
- id: recover
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 1155
  has: if (ECDSA.recover(ethHash, signature) == oracle) {
  says: each oracle signature is recovered with ECDSA and compared with the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 737
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 738
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that gives no address makes the check revert
  for:
  - justification
  - what
- id: oracle-buy-req
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  line: 985
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature),
    "signature invalid");
  says: oracleBuyDHPT reverts unless the signature recovers the stored oracle
  for:
  - evidence-1
  - what
- id: oracle-buy
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: enableOracleBuy()(bool)
  is: true
  says: the oracle-signed buy is enabled
  for:
  - evidence-3
  - what
- id: oracle-sell
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: enableOracleSell()(bool)
  is: true
  says: the oracle-signed sell is enabled
  for:
  - evidence-3
  - what
- id: setter
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  lines:
  - 1247
  - 1252
  has: function setOracle(address _oracle) public onlyOwner { oracle = _oracle; }
  says: setOracle stores a new oracle, owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  lines:
  - 644
  - 645
  has: 'modifier onlyOwner() { require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions require the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: owner()(address)
  is: '0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB'
  says: the owner is 0x5a76f841
  for:
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: setOracle(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB'
  says: a setOracle call from the owner succeeds
  is: []
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger-call
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: setOracle(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: a setOracle call from another account reverts
  for:
  - notes
- id: owner-owners
  call: '0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb'
  fn: getOwners()(address[])
  is:
  - '0x03fFAbf308822b38e68D0F9ae926096117b632EF'
  - '0x284a7F74c73340C08ce413Edf44101c23243c66c'
  - '0x4f9DFeF24E6C5109a7869981f3fFDD865C8546A5'
  - '0x253956AEDC059947e700071bc6D74Bd8E34Fe2Ab'
  - '0x738f25847A2bD6dEe11e3ccf438572Daa1b413f6'
  says: the owner Safe lists five owners
  for:
  - evidence-2
  - justification
- id: owner-threshold
  call: '0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs three signatures
  for:
  - evidence-2
  - justification
- id: owner-version
  call: '0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Gnosis Safe 1.3.0
  for:
  - evidence-2
  - justification
- id: owner-nonce
  call: '0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb'
  fn: nonce()(uint256)
  is: 323
  says: the owner Safe has executed 323 transactions
  for:
  - evidence-2
  - justification
- id: impl-slot
  storage: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aeec326c2380c033b9cda839517d28059dea956c'
  says: the proxy delegates to the DHPTSwap implementation 0xaeec326c
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  is: 50000000000000000000
  says: the contract holds 50 DAI
  for:
  - whose
- id: buy-deposit
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  lines:
  - 907
  - 914
  has: IERC20(stableCoin).transferFrom( msg.sender, address(this), stableCoinAmount )
  says: buyers pay stablecoins into the contract
  for:
  - whose
- id: withdraw
  source: '0xaeec326c2380c033b9cda839517d28059dea956c'
  file: DHPTSwap.sol
  lines:
  - 1261
  - 1272
  has: function withdrawToken(address tokenAddress, uint256 amount) public onlyDao
  says: the DAO can withdraw any token the contract holds
  for:
  - whose
- id: dao
  call: '0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf'
  fn: dao()(address)
  is: '0xfF44B48abad9cb7A2485f829E5c9A4d1cee623c9'
  says: the DAO is 0xfF44B48a
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9fe31dc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): DHPTSwap
    oracle-signed trades recover the oracle with ECDSA and require the stored oracle; the oracle has no code and
    both switches are on; the owner, a live 3-of-5 Safe, can call setOracle directly. Author and refuter agree;
    no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: verified source recovers the oracle signature with ECDSA and requires the stored oracle, the oracle has no code and both switches are on, and the owner 3-of-5 Safe can call setOracle directly; the amended text covers it, so no unfixed field; no other card covers this contract."
  claims: "690bbcce0a2dd612476fc9213e04b04841f3a50e3aba9f67d1f6f1dc31972642"
related: []
---

## What happens

DHPTSwap swaps dHEDGE pool tokens for stablecoins; its oracle-signed trades take a price signed by one stored oracle key using ECDSA. Both oracle switches are on; if the key's account takes real code, those trades revert until the owner sets a new oracle, and an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xaeec326c2380c033b9cda839517d28059dea956c#code) recovers each oracle signature with ECDSA and requires the stored oracle.
- setOracle, owner only, stores a new oracle; the owner is a 3-of-5 Safe [0x5a76…](https://etherscan.io/address/0x5a76f841bfe5182f04bf511fc0ecf88c27189fcb) that can call it.
- The oracle key [0xD8D7…](https://etherscan.io/address/0xd8d7aa0c79e1caba10cdc748c23ff1df372aa465) has no code today, and the oracle-signed buy and sell are both enabled.

## Reviewer notes

### Mechanism

DHPTSwap (implementation 0xaeec326c2380c033b9cda839517d28059dea956c behind the EIP-1967 proxy 0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf) swaps dHEDGE pool tokens for stablecoins. The oracle functions oracleBuyDHPT, oracleSellDHPT, oracleBuyDHPTFrom and oracleSwapDHPT (lines 977-1145) call _isOracleSigValid or _isOracleSwapSigValid (lines 1147-1175), which hash (msg.sender, blockNumber, pool, price, amount) with toEthSignedMessageHash and compare ECDSA.recover(ethHash, signature) with the stored oracle (lines 1155, 1170). ECDSA.recover (lines 699-741) calls the ecrecover precompile (line 737) and requires the result not to be address(0) (line 738). Under EIP-8151, ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so ECDSA.recover reverts with 'ECDSA: invalid signature' and the oracle functions revert. The stored oracle is 0xD8D7Aa0C79e1CABa10CdC748C23fF1dF372AA465 (no code, nonce 0), written by initialize (line 841) and setOracle (lines 1247-1252, onlyOwner, lines 644-645). The owner 0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB is a Gnosis Safe 1.3.0, 3 of 5 owners, nonce 323; setOracle from it succeeds and from a stranger reverts. enableOracleBuy and enableOracleSell are true. The contract holds 50 DAI, withdrawable by the DAO 0xfF44B48abad9cb7A2485f829E5c9A4d1cee623c9 (withdrawToken, onlyDao, lines 1261-1272). The key can be replaced on a direct call behind onlyOwner, so the amended EIP-8151 covers this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _isOracleSigValid compares the ECDSA recovery with the stored oracle and never calls the signer (lines 1147-1160).
- Ruled out: The implementation alone as the address in use: the proxy 0xc9fe31dc3b060706ae307bffbecd74a74c6f6ddf delegates to it (EIP-1967 slot) and is initialized (oracle 0xD8D7Aa0C79e1CABa10CdC748C23fF1dF372AA465, owner 0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB, enableOracleBuy and enableOracleSell true).
- Ruled out: A closed oracle path: enableOracleBuy and enableOracleSell are both true at block 26,438,999; enableBuySell (onlyOwner) can toggle them.
- Ruled out: A dead or absent owner: the owner 0x5a76f841bFe5182f04bf511fC0Ecf88C27189FCB is a Gnosis Safe 1.3.0 with 3 of 5 owners and nonce 323; setOracle from it succeeds and from a stranger reverts.
- Ruled out: A key fixed in code, replaceable only by an upgrade, or replaced only by the signatures of the keys it replaces: setOracle is onlyOwner and writes oracle directly (lines 1247-1252); the owner is live.
- Ruled out: A second signed path: buyDHPT, sellDHPT and swapDHPT price from the pool on chain and recover no signature; the four oracle functions are the ones that stop.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
