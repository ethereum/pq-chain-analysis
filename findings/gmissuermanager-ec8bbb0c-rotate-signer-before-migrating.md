---
id: gmissuermanager-ec8bbb0c-rotate-signer-before-migrating
format: 2
title: Ondo's GM issuer stops minting if Alpaca's signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if Alpaca's signing key moves its account to real code; the admin timelock can grant
  the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  name: GMIssuerManager
  project: ondo
  code: verified
  code_url: https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code
  proxy_of: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  copies: 1
  upgradeable: 'yes'
  admin: '0x48f4197fd803cd83b98bd8a097eed8af218b4760'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have Alpaca rotate its signing key, then grant the new key the signer role and revoke the old one before
  that account takes real code.
evidence_level: source
checks:
- id: author
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  line: 40
  has: '@author Ondo Finance'
  says: the verified source names Ondo Finance as its author
  for:
  - project
- id: recover
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  lines:
  - 180
  - 181
  has: signer = ECDSA.recover(_hashTypedDataV4(IssuerLib.hashMintRequest(req)), signature); if (!hasRole(ALPACA_SIGNER_ROLE,
    signer)) revert IssuerTypes.InvalidSigner();
  says: the mint's signer is recovered with ECDSA and must hold the signer role
  for:
  - evidence-1
  - what
- id: role-name
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  lines:
  - 67
  - 68
  has: Role for the Alpaca signing keys whose EIP-712 signatures authorize mints
  says: the role is for Alpaca's keys whose signatures authorize mints
  for:
  - what
- id: role-const
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  line: 68
  has: bytes32 public constant ALPACA_SIGNER_ROLE = keccak256("ALPACA_SIGNER_ROLE");
  says: the role is ALPACA_SIGNER_ROLE, keccak of its name
  for:
  - evidence-1
  - what
- id: mint-call
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/issuerLib/IssuerLib.sol
  line: 137
  has: IRWALike(gmToken).mint(req.walletAddress, gmTokenAmount);
  says: a signed request mints the GM token to the named wallet
  for:
  - what
- id: submitter-role
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  line: 139
  has: ) external nonReentrant onlyRole(SUBMITTER_ROLE) {
  says: a submitter holding its own role sends the signed mint
  for:
  - what
- id: redeem-direct
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/globalMarkets/issuer/GMIssuerManager.sol
  line: 196
  has: function redeem(address gmToken, uint256 amount) external nonReentrant {
  says: redeems are direct calls that need no signature
  for:
  - what
- id: ecdsa-lib
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/external/openzeppelin-v5/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and nothing else
  for:
  - evidence-1
- id: grant
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole is open only to the role's admin role
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole is open only to the role's admin role
  for:
  - action
- id: admin-const
  source: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  file: contracts/external/openzeppelin-v5/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 56
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: DEFAULT_ADMIN_ROLE is the zero role
  for:
  - notes
- id: no-1271
  bytecode: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation's code
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - justification
  - what
- id: signer-count
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  is: '1'
  says: the signer role has one member at the block
  for:
  - evidence-2
- id: signer0
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  - '0'
  is: '0x27b48877b4c056922f2659dd92c7d3ff2595e4dd'
  says: the one signer is 0x27b4...e4dd
  for:
  - evidence-2
  - justification
  - what
- id: signer-has
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  - '0x27b48877b4c056922f2659dd92c7d3ff2595e4dd'
  is: true
  says: 0x27b4...e4dd holds the signer role
  for:
  - notes
- id: signer-code
  code: '0x27b48877b4c056922f2659dd92c7d3ff2595e4dd'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
  - justification
  - what
- id: admin-count
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the default admin role
  for:
  - notes
- id: admin0
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  says: the default admin is 0x3715...34f1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-ok
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: grantRole(bytes32,address)()
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  - '0x1111111111111111111111111111111111111111'
  from: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  is: 0x
  says: a call from the admin installs a new signer key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant-denied
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: grantRole(bytes32,address)()
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: any other address cannot grant the signer role
  for:
  - notes
- id: revoke-ok
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x742e9758bb8517732aa7f53246de4ee8ca3fb2a828e6296a1bbbabf4ab7da5bb'
  - '0x27b48877b4c056922f2659dd92c7d3ff2595e4dd'
  from: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  is: 0x
  says: the admin can revoke the old signer key
  for:
  - action
  - evidence-3
- id: timelock
  call: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  fn: getMinDelay()(uint256)
  args: []
  is: '7200'
  says: the admin is a timelock with a 7,200-second delay
  for:
  - evidence-3
  - justification
- id: timelock-code
  code: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  is: contract
  says: the admin role holder is a contract, not an EOA
  for:
  - notes
- id: proposer
  call: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0'
  is: '0x71a4d411b5f7941dee020417fca30413712f1646'
  says: the timelock's proposer is 0x71a4...1646
  for:
  - notes
- id: proposer-code
  code: '0x71a4d411b5f7941dee020417fca30413712f1646'
  is: contract
  says: the proposer is a contract, a Safe
  for:
  - notes
- id: safe-version
  call: '0x71a4d411b5f7941dee020417fca30413712f1646'
  fn: VERSION()(string)
  args: []
  is: 1.4.1
  says: the proposer is a Gnosis Safe 1.4.1
  for:
  - notes
- id: safe-threshold
  call: '0x71a4d411b5f7941dee020417fca30413712f1646'
  fn: getThreshold()(uint256)
  args: []
  is: '4'
  says: the Safe needs 4 owner signatures to act
  for:
  - notes
- id: safe-nonce
  call: '0x71a4d411b5f7941dee020417fca30413712f1646'
  fn: nonce()(uint256)
  args: []
  is: '183'
  says: the Safe has executed 183 transactions, so it is live
  for:
  - notes
- id: mints-paused
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: mintsPaused()(bool)
  args: []
  is: false
  says: mints are not paused at the block
  for:
  - notes
- id: network
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: network()(string)
  args: []
  is: ethereum
  says: the proxy is initialized with the ethereum network
  for:
  - notes
- id: submitter0
  call: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe1a65d1a914580ff6931bc952f0fb26573e9282358a4458bceb9ccc6d923d041'
  - '0'
  is: '0xbef069828ed464cb6c41b60e608749e4fe76edaf'
  says: one submitter holds the relayer role
  for:
  - notes
- id: submitter-nonce
  nonce: '0xbef069828ed464cb6c41b60e608749e4fe76edaf'
  is: '101'
  says: the submitter has sent 101 transactions, a live relayer
  for:
  - notes
- id: impl-slot
  storage: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000088e7dc15e79fb8531c7a853843d14c634b6c5bca'
  says: the EIP-1967 implementation slot holds 0x88e7...5bca
  for:
  - notes
- id: admin-slot
  storage: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000048f4197fd803cd83b98bd8a097eed8af218b4760'
  says: the EIP-1967 admin slot holds 0x48f4...4760
  for:
  - notes
- id: proxy-code
  code: '0xec8bbb0c90c0b5f4d8240d0f7b49da3b0aa41f4e'
  is: contract
  bytes: 2103
  says: the proxy has 2,103 bytes of code
  for:
  - notes
- id: impl-code
  code: '0x88e7dc15e79fb8531c7a853843d14c634b6c5bca'
  is: contract
  bytes: 19128
  says: the implementation has 19,128 bytes of code
  for:
  - notes
- id: proxyadmin-code
  code: '0x48f4197fd803cd83b98bd8a097eed8af218b4760'
  is: contract
  says: the proxy admin is a contract, a ProxyAdmin
  for:
  - notes
- id: proxyadmin-owner
  call: '0x48f4197fd803cd83b98bd8a097eed8af218b4760'
  fn: owner()(address)
  args: []
  is: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  says: the proxy admin is owned by the same timelock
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
- who: r-ec8bbb0c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-ec8bbb0c + refuter r-ec8bbb0c agree: proxy of GMIssuerManager, sole signer key codeless,
    mints revert after its account takes code until a timelock grant or upgrade; nothing locked'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy's mint recovers with ECDSA and requires ALPACA_SIGNER_ROLE, the sole role member has no code, and the timelock admin can grant and revoke the role, so the card is a migration notice with a fix."
  claims: "ac9e789235d8964f0d35fd6df8b7c9d10dc8c3e681ac889cf5a576e05dc8d73b"
related: []
---

## What happens

The proxy mints GM tokens only on a request Alpaca signs with ECDSA, checked against the signer role. If that account takes real code, the recovery stops returning it and mints revert until the team replaces the key. Redeems are direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [processMint](https://etherscan.io/address/0x88e7dc15e79fb8531c7a853843d14c634b6c5bca#code) recovers the request's signer with ECDSA and requires ALPACA_SIGNER_ROLE; there is no ERC-1271 path.
- The role has [one member](https://etherscan.io/address/0x27b48877b4c056922f2659dd92c7d3ff2595e4dd), an account with no code at block 26,438,999.
- The [timelock](https://etherscan.io/address/0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1) holding the default admin role can grant the signer role to a new key and revoke the old one.

## Reviewer notes

### Mechanism

processMint and processMintPrivileged (GMIssuerManager.sol lines 135-169) both call _authorizeSignedMint, which hashes the mint request for EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 180; ecrecover at ECDSA.sol line 142) and requires ALPACA_SIGNER_ROLE on the recovered address (line 181); a submitter holding SUBMITTER_ROLE (line 139) sends the call, and a signed request mints the GM token to the request's wallet (IssuerLib.sol line 137). The role has one member at the block, 0x27b4...e4dd, an account with no code. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is zero), held by one account, 0x3715...34f1, a contract whose getMinDelay returns 7,200 seconds and whose proposer is a Gnosis Safe 1.4.1 with threshold 4 and nonce 183; grantRole and revokeRole are onlyRole(getRoleAdmin(role)) (AccessControlUpgradeable.sol lines 143 and 158), and an eth_call from 0x3715... to either succeeds while one from another address reverts. The proxy's EIP-1967 admin is the ProxyAdmin 0x48f4...4760, whose owner() is the same 0x3715.... Mints are not paused and the network is set. Redeems (line 196) are direct calls with no signature. With empty output from the precompile the recovered address cannot be the signer, so the role check fails and the mint reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: the contract's only recovery is ECDSA.recover (line 180), which calls the precompile (ECDSA.sol line 142); there is no isValidSignature call.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all remaining gas, so nothing fails under the change with nobody migrating.
- Ruled out: the key unset or the path closed: hasRole is true for 0x27b4...e4dd, mintsPaused is false and a submitter with nonce 101 holds SUBMITTER_ROLE.
- Ruled out: an unused implementation: this address is a proxy with its own state (roles, network and EIP-712 domain set at the block) and the EIP-1967 slot points at the verified implementation 0x88e7...5bca.
- Ruled out: a direct mint path without a signature: processMint and processMintPrivileged both call _authorizeSignedMint.
- Ruled out: replacing the key needing an upgrade: an eth_call from the timelock to grantRole succeeds without touching the implementation; the ProxyAdmin, owned by the same timelock, could also upgrade.
- Ruled out: the signer's account being a contract already: it has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
