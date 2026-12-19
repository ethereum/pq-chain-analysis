---
id: oracle-634ab8f3-fixed-gas-recovery
format: 2
title: TokenCard oracle's fixed 3,000-gas recovery rejects every signed rate
status: confirmed
severity: LOW
justification: The gas is fixed in code, but admins can set rates on the whitelist directly and the live owner can
  add admins.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  name: Oracle
  project: tokencard
  code: verified
  code_url: https://etherscan.io/address/0x634ab8f3f791a905b6e6ea72c33483401ed56e6b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 931
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an admin set rates through the whitelist's updateTokenRate, or point the oracle's ENS node to a fixed
  oracle.
evidence_level: source
checks:
- id: gas
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 3984
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: versig
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4425
  has: return signatureOK && signer == address(uint160(uint256(keccak256(_publicKey))));
  says: a rate counts only when the recovery succeeds and returns CryptoCompare's key
  for:
  - evidence-2
  - what
- id: revsig
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4386
  has: revert("invalid signature");
  says: a failed signature check reverts the callback
  for:
  - evidence-2
  - what
- id: cb
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4251
  has: (valid, timestamp) = _verifyProof(_result, _proof, cryptoCompareAPIPublicKey, lastUpdate);
  says: the Oraclize callback checks the CryptoCompare proof before it writes a rate
  for:
  - evidence-2
  - what
- id: write
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4262
  has: _updateTokenRate(token, parsedRate, parsedLastUpdate);
  says: only a verified callback writes the rate to the token whitelist
  for:
  - evidence-2
  - what
- id: adminpath
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 2357
  has: require (_isAdmin(msg.sender) || msg.sender == oracleAddress, "either oracle or admin");
  says: the whitelist's updateTokenRate accepts an admin as well as the oracle
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminrev
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  data: '0xd545782e0000000000000000000000000d8775f648430679a709e98d2b0cb6250d2887ef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: either oracle or admin
  says: the deployed whitelist checks the caller against the oracle or an admin
  for:
  - action
  - evidence-3
  - justification
  - what
- id: oraclecan
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  data: '0xd545782e0000000000000000000000000d8775f648430679a709e98d2b0cb6250d2887ef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  is: 0x
  says: the deployed whitelist accepts a rate from this oracle, so this address is the live oracle
  for:
  - evidence-3
  - what
- id: twnode
  call: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  fn: tokenWhitelistNode()(bytes32)
  is: '0xe84f90570f13fe09f288f2411ff9cf50da611ed0c7db7f73d48053ffc974d396'
  says: the oracle's token whitelist ENS node
  for:
  - notes
- id: twaddr
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: addr(bytes32)(address)
  args:
  - '0xe84f90570f13fe09f288f2411ff9cf50da611ed0c7db7f73d48053ffc974d396'
  is: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  says: that node resolves to the whitelist 0x723b...12a9
  for:
  - notes
- id: onode
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  fn: oracleNode()(bytes32)
  is: '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  says: the whitelist's oracle ENS node
  for:
  - action
- id: oaddr
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: addr(bytes32)(address)
  args:
  - '0x3e6619339eb0a070dc69fcbd6cad36c338032c0c9750e26b8b76ab1ec06aa3d8'
  is: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  says: the oracle node resolves to this address
  for:
  - action
  - what
- id: ctaddr
  call: '0x226159d592e2b063810a10ebf6dcbada94ed68b8'
  fn: addr(bytes32)(address)
  args:
  - '0x7f2ce995617d2816b426c5c8698c5ec2952f7a34bb10f38326f74933d5893697'
  is: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  says: the controller node resolves to the controller 0x5f58...d7e0
  for:
  - notes
- id: admincount
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  fn: adminCount()(uint256)
  is: '3'
  says: the controller has three admins
  for:
  - justification
  - what
- id: ctowner
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  fn: owner()(address)
  is: '0x846979ff59f5615475c2d0c0d660b28d74dbd1c6'
  says: the controller's owner
  for:
  - justification
- id: ownercode
  code: '0x846979ff59f5615475c2d0c0d660b28d74dbd1c6'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x846979ff59f5615475c2d0c0d660b28d74dbd1c6'
  is: 5
  says: the owner has sent transactions
  for:
  - justification
- id: notstopped
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  fn: isStopped()(bool)
  is: false
  says: the controller is not stopped
  for:
  - justification
- id: addadmin
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  data: '0x70480275000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x846979ff59f5615475c2d0c0d660b28d74dbd1c6'
  is: 0x
  says: the owner can add an admin at the block
  for:
  - justification
- id: addadminrev
  call: '0x5f58afc2eba06fbc2dcc0a5551f4145b82c8d7e0'
  data: '0x70480275000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: sender is not an owner
  says: another address cannot add an admin
  for:
  - justification
- id: batlast
  call: '0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9'
  fn: getTokenInfo(address)(string,uint256,uint256,bool,bool,bool,uint256)
  args:
  - '0x0d8775f648430679a709e98d2b0cb6250d2887ef'
  is:
  - BAT
  - '1000000000000000000'
  - '661600000000000'
  - 'true'
  - 'false'
  - 'false'
  - '20200808171021'
  says: the BAT rate was last updated on 2020-08-08
  for:
  - notes
- id: claim
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4230
  has: function claim(address payable _to, address _asset, uint _amount) external onlyAdmin {
  says: an admin can withdraw the oracle's ETH
  for:
  - whose
- id: fees
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4297
  has: '} else if (oraclize_getPrice("URL") * tokenAddresses.length > address(this).balance) {'
  says: the oracle pays its queries from its own balance
  for:
  - whose
- id: fund
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 4218
  has: function updateTokenRates(uint _gasLimit) external payable onlyController {
  says: controllers fund and send the rate queries
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  is: '515750000000000100'
  says: ETH held at the block
  for:
  - whose
- id: no-proxy
  storage: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: team
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: 'Oracle.sol'
  line: 5
  has: 'Copyright (C) 2019 The Contract Wallet Company Limited'
  says: 'the source''s header names The Contract Wallet Company, which runs TokenCard (line 2319 names the TokenCard)'
  for:
  - notes
  - project
- id: team-name
  source: '0x634ab8f3f791a905b6e6ea72c33483401ed56e6b'
  file: Oracle.sol
  line: 2319
  has: Flags if token is loadable to the TokenCard
  says: the verified source names the TokenCard, the product its token list serves
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-634ab8f3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: TokenCard oracle: its signed CryptoCompare rates recover with a fixed 3,000 gas and fail under
    EIP-8151, but the token whitelist''s updateTokenRate accepts a live admin directly (3 admins, unpaused controller,
    live owner): an update path with no recovery, LOW by the PQ-14 rule. Rates unchanged since 2020-08-08. Re-rated
    MEDIUM to LOW. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team tokencard: Oracle.sol line 5 of the verified source reads \"Copyright (C) 2019 The Contract Wallet Company Limited\"; the card's other checks still hold on the node."
  claims: "9250bb37d0c3015772dcbbc5961d7998823a9264eb11347282740a8c66d890cd"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the same header and code are in TokenCard's own repository (tokencard/contracts, contracts/oracle.sol line 3 a"
  claims: "b73d4dcb394722a1e45bcf0f117f64fa5517cd336a03b7e7c4319a8acb896723"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tokencard: Oracle.sol:5 reads \"Copyright (C) 2019 The Contract Wallet Company Limited\"; all 39 checks and the header facts hold on the node"
  claims: "8a838652ba35b6748b2fc402c4fec4a651f349d9e256bfd1c5c3cf9c2e806e7c"
related: []
---

## What happens

The oracle checks each CryptoCompare rate with ecrecover given a fixed 3,000 gas, so under EIP-8151 every rate update reverts. Admins can still set rates directly. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x634ab8f3f791a905b6e6ea72c33483401ed56e6b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x634ab8f3f791a905b6e6ea72c33483401ed56e6b#code) reverts unless the recovery returns CryptoCompare's key; only then is a rate written.
- [updateTokenRate](https://etherscan.io/address/0x723b5ef3ce4137e46027e41cc84d905dcb6a12a9#code) on the whitelist accepts this oracle or an admin.

## Reviewer notes

### Mechanism

updateTokenRates (controllers, payable) sends one Oraclize URL query per whitelisted token, paid from the oracle's balance. __callback checks the Oraclize sender, then _verifyProof: _verifySignature runs ecrecovery on the SHA-256 of the signed headers and compares the result with the address of the stored CryptoCompare public key; a failure reverts with 'invalid signature'. ecrecovery reaches safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, signatureOK is false and every callback reverts, so the oracle writes no rate. The token whitelist (ENS node tokenWhitelistNode, 0x723b...12a9) accepts updateTokenRate from the address its oracle node resolves to (this one) or from a controller admin, so admins can set rates without the recovery; the controller (0x5f58...d7e0) has three admins and a live owner who can add more. The ETH held prefunds queries; admins withdraw it with claim. Rates have not moved since August 2020 (BAT lastUpdate 20200808171021).

### Checks

- Team: line 5 of Oracle.sol in the verified source reads "Copyright (C) 2019 The Contract Wallet Company Limited".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the oracle is no proxy and the gas is a literal; updateCryptoCompareAPIPublicKey replaces the key, not the gas.
- Ruled out: locked funds: admins withdraw the oracle's ETH with claim.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Team: the same header and code are in TokenCard's own repository (tokencard/contracts, contracts/oracle.sol line 3 at ea5d68f6), the GitHub organisation of Monolith, which runs the TokenCard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
