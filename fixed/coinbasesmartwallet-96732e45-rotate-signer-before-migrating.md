---
id: coinbasesmartwallet-96732e45-rotate-signer-before-migrating
format: 2
title: Coinbase wallet account must add an owner before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code without first adding another owner; the delegation keeps
  working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  name: CoinbaseSmartWallet
  project: coinbase
  code: verified
  code_url: https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code
  proxy_of: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  copies: 97193
  family: '0xb69486085287804568fa5f5b2023f0433289dec044bae17ac71ac2d8225c64c6'
  upgradeable: 'yes'
value:
  usd: 933741
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: funds-locked
action: Add another owner before the account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: delegation
  target: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  says: the account's code is an EIP-7702 delegation to Coinbase's EIP7702Proxy
  for:
  - evidence-3
  - justification
  - action
  - what
  - whose
- id: nonce
  nonce: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: 184
  says: 'the account has sent 184 transactions: an EOA in use'
  for:
  - notes
- id: impl
  storage: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  says: the proxy's ERC-1967 slot at the account points to CoinbaseSmartWallet
  for:
  - what
- id: cbname
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 335
  has: return ("Coinbase Smart Wallet", "1");
  says: the logic names itself Coinbase Smart Wallet
  for:
  - what
- id: proxyauthor
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  line: 19
  has: /// @author Coinbase (https://github.com/base/eip-7702-proxy)
  says: the delegate proxy is Coinbase's
  for:
  - evidence-3
  - project
- id: next
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: nextOwnerIndex()(uint256)
  is: '2'
  says: two owners were ever added
  for:
  - what
- id: removed
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: removedOwnersCount()(uint256)
  is: '0'
  says: 'none was removed: the owners are indexes 0 and 1'
  for:
  - what
- id: own0
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: ownerAtIndex(uint256)(bytes)
  args:
  - '0'
  is: '0x00000000000000000000000096732e45457c78e34d02fcea65c99420dbc45219'
  says: owner 0 is the account's own address
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: own1
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: ownerAtIndex(uint256)(bytes)
  args:
  - '1'
  is: '0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad'
  says: owner 1 is the SpendPermissionManager contract
  for:
  - what
- id: spmname
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  line: 25
  has: contract SpendPermissionManager is EIP712 {
  says: owner 1 runs Coinbase's SpendPermissionManager
  for:
  - what
- id: spm1271
  selector: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: SpendPermissionManager answers no ERC-1271 request, so it signs nothing
  for:
  - what
- id: spmspend
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  lines:
  - 420
  - 422
  has: requireSender(spendPermission.spender)
  says: spend is called only by the spender of a permission
  for:
  - notes
- id: spmapprove
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  lines:
  - 277
  - 279
  has: requireSender(spendPermission.account)
  says: a permission is approved directly only by the account itself
  for:
  - notes
- id: uop
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 170
  has: if (_isValidSignature(userOpHash, userOp.signature)) {
  says: user operations are validated by the owner signature check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/ERC1271.sol
  line: 70
  has: 'if (_isValidSignature({hash: replaySafeHash(hash), signature: signature})) {'
  says: ERC-1271 replies come from the same owner signature check
  for:
  - evidence-1
  - what
- id: ownidx
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 299
  has: bytes memory ownerBytes = ownerAtIndex(sigWrapper.ownerIndex);
  says: the signature names a stored owner by index
  for:
  - evidence-1
  - what
- id: sigcheck
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 313
  has: return SignatureCheckerLib.isValidSignatureNow(owner, hash, sigWrapper.signatureData);
  says: an address owner's signature is checked by ecrecover, else by ERC-1271 on that owner
  for:
  - evidence-1
  - what
- id: proxyset
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  lines:
  - 100
  - 101
  has: if (signer != address(this)) revert InvalidSignature();
  says: the proxy's setImplementation needs the account's own ECDSA signature
  for:
  - notes
- id: proxyfb
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  lines:
  - 133
  - 134
  has: if (error == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: the proxy's ERC-1271 fallback accepts only the account's own key
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: '417197668452220853808'
  says: the account holds 417.2 ETH
  for:
  - evidence-3
  - whose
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
- id: realcode-ok
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  data: '0x1626ba7e4723c0f020a53068529d3354fc8a6fe336c6042249569173b9a3150e9263a53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041dec5e1b7a42d52269d509995b4be3bca0100da61fb40f6fe6a847d9d841035ce48a754e099fc1faa1e6a0911000ff4fb5ce6cca4829863449e0aac32eb027ac01c00000000000000000000000000000000000000000000000000000000000000'
  override: &id001
    '0x96732e45457c78e34d02fcea65c99420dbc45219':
      code: '0x608060405260043610610a7e575f3560e01c80631626ba7e1461003b5780633e1370fc146100365763da9c868003610a7e57610185565b6100f4565b346100c25760407ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c25760243567ffffffffffffffff81116100c25761009861008f60209236906004016100c6565b90600435610382565b7fffffffff0000000000000000000000000000000000000000000000000000000060405191168152f35b5f80fd5b9181601f840112156100c25782359167ffffffffffffffff83116100c257602083818601950101116100c257565b346100c2575f7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c257602060405173ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000d0ff13c28679fdd75bc09c0a430a0089bf8b95a8168152f35b6044359073ffffffffffffffffffffffffffffffffffffffff821682036100c257565b346100c25760c07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c25760043573ffffffffffffffffffffffffffffffffffffffff811681036100c25767ffffffffffffffff906024358281116100c2576101f69036906004016100c6565b919092610201610162565b906084359081116100c25761021a9036906004016100c6565b92909160a4359485151586036100c257610237966064359361054f565b005b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b90601f7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0910116810190811067ffffffffffffffff8211176102a757604052565b610239565b67ffffffffffffffff81116102a757601f017fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe01660200190565b3d15610310573d906102f7826102ac565b916103056040519384610266565b82523d5f602084013e565b606090565b929192610321826102ac565b9161032f6040519384610266565b8294818452818301116100c2578281602093845f960137010152565b6004111561035557565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52602160045260245ffd5b90915f8061038e6108ac565b604051368382378036810184815203915af46103a86102e6565b816104f1575b81610474575b5061044d576103ce926103c8913691610315565b90610912565b506103d88161034b565b15908161042d575b50610409577fffffffff0000000000000000000000000000000000000000000000000000000090565b7f1626ba7e0000000000000000000000000000000000000000000000000000000090565b73ffffffffffffffffffffffffffffffffffffffff16301490505f6103e0565b5050507f1626ba7e0000000000000000000000000000000000000000000000000000000090565b7f1626ba7e000000000000000000000000000000000000000000000000000000009150602081519101517fffffffff0000000000000000000000000000000000000000000000000000000091818380931691600481106104db575b5050905016145f6103b4565b8391925060040360031b1b161681905f806104cf565b805160201491506103ae565b908160209103126100c2575190565b6040513d5f823e3d90fd5b908160209103126100c257517fffffffff00000000000000000000000000000000000000000000000000000000811681036100c25790565b9396959491929487421015610882575f961561087b5786925b73ffffffffffffffffffffffffffffffffffffffff98604051907f69615a4c0000000000000000000000000000000000000000000000000000000082528a8260048160209d8e947f000000000000000000000000d0ff13c28679fdd75bc09c0a430a0089bf8b95a8165af191821561081d575f9261084c575b50897f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc968c885416928b36610617908c8b610315565b8481519101208c6040519687968701987f0000000000000000000000007702cb554e6bfb442cb743a7df23154544a7176c6106c8978b94610100969299989793919961012087019a7fac9bb44dd5eb0fdeb02bca7ed2ca5ea2b6898f5797e4367ae51e66bb420f19048852602088015273ffffffffffffffffffffffffffffffffffffffff9586938480931660408a015260608901521660808701521660a085015260c08401521660e08201520152565b037fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0810182526106f89082610266565b51902091369061070792610315565b6107109161094c565b873091160361082257859361072b6107319289953691610315565b90610965565b546040517fccd10cc8000000000000000000000000000000000000000000000000000000008082523060048301529290911673ffffffffffffffffffffffffffffffffffffffff1660248201529094909283916044918391165afa90811561081d577fffffffff00000000000000000000000000000000000000000000000000000000925f926107f0575b505016036107c657565b60046040517f4af26915000000000000000000000000000000000000000000000000000000008152fd5b61080f9250803d10610816575b6108078183610266565b810190610517565b5f806107bc565b503d6107fd565b61050c565b60046040517f8baa579f000000000000000000000000000000000000000000000000000000008152fd5b61086d9192508a3d8c11610874575b6108658183610266565b8101906104fd565b905f6105e1565b503d61085b565b4692610568565b60046040517f0819bdcd000000000000000000000000000000000000000000000000000000008152fd5b73ffffffffffffffffffffffffffffffffffffffff7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc54169081156108ed57565b7f0000000000000000000000002a8010a9d71d2a5aea19d040f8b4797789a194a99150565b81519190604183036109425761093b9250602082015190606060408401519301515f1a90610aa2565b9192909190565b50505f9160029190565b6109629161095991610912565b90929192610b31565b90565b90813b15610a375773ffffffffffffffffffffffffffffffffffffffff82167f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc817fffffffffffffffffffffffff00000000000000000000000000000000000000008254161790557fbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b5f80a2805115610a0457610a0191610c08565b50565b505034610a0d57565b60046040517fb398979f000000000000000000000000000000000000000000000000000000008152fd5b60248273ffffffffffffffffffffffffffffffffffffffff604051917f4c9c8ce3000000000000000000000000000000000000000000000000000000008352166004820152fd5b5f80610a886108ac565b368280378136915af43d5f803e15610a9e573d5ff35b3d5ffd5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411610b26579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa1561081d575f5173ffffffffffffffffffffffffffffffffffffffff811615610b1c57905f905f90565b505f906001905f90565b5050505f9160039190565b610b3a8161034b565b80610b43575050565b610b4c8161034b565b60018103610b7e5760046040517ff645eedf000000000000000000000000000000000000000000000000000000008152fd5b610b878161034b565b60028103610bc1576040517ffce698f700000000000000000000000000000000000000000000000000000000815260048101839052602490fd5b80610bcd60039261034b565b14610bd55750565b6040517fd78bce0c0000000000000000000000000000000000000000000000000000000081526004810191909152602490fd5b5f8061096293602081519101845af4610c1f6102e6565b9190610c5f5750805115610c3557805190602001fd5b60046040517fd6bda275000000000000000000000000000000000000000000000000000000008152fd5b81511580610cb7575b610c70575090565b60249073ffffffffffffffffffffffffffffffffffffffff604051917f9996b315000000000000000000000000000000000000000000000000000000008352166004820152fd5b50803b15610c6856fea2646970667358221220f5bebb9e60fcf6a1b1c008136898261f08bbae6d7be7a7b6f4b52909817c846064736f6c63430008170033'
      stateDiff:
        '0x844514e8442c5e1c0258040c4370fe33b2e2fb076249d305d53d78df92351cc1': '0x0000000000000000000000000000000000000000000000000000000000000041'
        '0xf28cd77fed76cb857979a891fcc2c21487f6fa6009ca31ae4e83af6e835f69d8': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with the delegate code at the account and a test key stored as owner, ERC-1271 accepts that key's signature
  for:
  - evidence-1
  - justification
  - what
- id: realcode-other
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  data: '0x1626ba7e4723c0f020a53068529d3354fc8a6fe336c6042249569173b9a3150e9263a53d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d019e1e2bfa3bd7c492e66876b59e952d54bc7f644c7cb19bac163126fbff86104ec6350d30b8cac089e13e52a3a6d9b15209a503b57af51579504fe6ecda5381c00000000000000000000000000000000000000000000000000000000000000'
  override: *id001
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'the same check refuses another key''s signature: only the account''s own key is accepted'
  for:
  - evidence-1
  - justification
  - what
- id: ownfunc
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  line: 101
  has: function addOwnerAddress(address owner) external virtual onlyOwner {
  says: addOwnerAddress adds an address owner behind onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownpub
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  line: 109
  has: function addOwnerPublicKey(bytes32 x, bytes32 y) external virtual onlyOwner {
  says: addOwnerPublicKey adds a passkey owner behind onlyOwner
  for:
  - action
  - what
- id: owncheck
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  lines:
  - 272
  - 276
  has: if (isOwnerAddress(msg.sender) || (msg.sender == address(this))) {
  says: onlyOwner passes when the sender is an owner or the account itself
  for:
  - action
  - justification
  - what
- id: selfadd
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: addOwnerAddress(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  override:
    '0x96732e45457c78e34d02fcea65c99420dbc45219':
      code: '0x608060405260043610610a7e575f3560e01c80631626ba7e1461003b5780633e1370fc146100365763da9c868003610a7e57610185565b6100f4565b346100c25760407ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c25760243567ffffffffffffffff81116100c25761009861008f60209236906004016100c6565b90600435610382565b7fffffffff0000000000000000000000000000000000000000000000000000000060405191168152f35b5f80fd5b9181601f840112156100c25782359167ffffffffffffffff83116100c257602083818601950101116100c257565b346100c2575f7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c257602060405173ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000d0ff13c28679fdd75bc09c0a430a0089bf8b95a8168152f35b6044359073ffffffffffffffffffffffffffffffffffffffff821682036100c257565b346100c25760c07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc3601126100c25760043573ffffffffffffffffffffffffffffffffffffffff811681036100c25767ffffffffffffffff906024358281116100c2576101f69036906004016100c6565b919092610201610162565b906084359081116100c25761021a9036906004016100c6565b92909160a4359485151586036100c257610237966064359361054f565b005b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b90601f7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0910116810190811067ffffffffffffffff8211176102a757604052565b610239565b67ffffffffffffffff81116102a757601f017fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe01660200190565b3d15610310573d906102f7826102ac565b916103056040519384610266565b82523d5f602084013e565b606090565b929192610321826102ac565b9161032f6040519384610266565b8294818452818301116100c2578281602093845f960137010152565b6004111561035557565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52602160045260245ffd5b90915f8061038e6108ac565b604051368382378036810184815203915af46103a86102e6565b816104f1575b81610474575b5061044d576103ce926103c8913691610315565b90610912565b506103d88161034b565b15908161042d575b50610409577fffffffff0000000000000000000000000000000000000000000000000000000090565b7f1626ba7e0000000000000000000000000000000000000000000000000000000090565b73ffffffffffffffffffffffffffffffffffffffff16301490505f6103e0565b5050507f1626ba7e0000000000000000000000000000000000000000000000000000000090565b7f1626ba7e000000000000000000000000000000000000000000000000000000009150602081519101517fffffffff0000000000000000000000000000000000000000000000000000000091818380931691600481106104db575b5050905016145f6103b4565b8391925060040360031b1b161681905f806104cf565b805160201491506103ae565b908160209103126100c2575190565b6040513d5f823e3d90fd5b908160209103126100c257517fffffffff00000000000000000000000000000000000000000000000000000000811681036100c25790565b9396959491929487421015610882575f961561087b5786925b73ffffffffffffffffffffffffffffffffffffffff98604051907f69615a4c0000000000000000000000000000000000000000000000000000000082528a8260048160209d8e947f000000000000000000000000d0ff13c28679fdd75bc09c0a430a0089bf8b95a8165af191821561081d575f9261084c575b50897f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc968c885416928b36610617908c8b610315565b8481519101208c6040519687968701987f0000000000000000000000007702cb554e6bfb442cb743a7df23154544a7176c6106c8978b94610100969299989793919961012087019a7fac9bb44dd5eb0fdeb02bca7ed2ca5ea2b6898f5797e4367ae51e66bb420f19048852602088015273ffffffffffffffffffffffffffffffffffffffff9586938480931660408a015260608901521660808701521660a085015260c08401521660e08201520152565b037fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0810182526106f89082610266565b51902091369061070792610315565b6107109161094c565b873091160361082257859361072b6107319289953691610315565b90610965565b546040517fccd10cc8000000000000000000000000000000000000000000000000000000008082523060048301529290911673ffffffffffffffffffffffffffffffffffffffff1660248201529094909283916044918391165afa90811561081d577fffffffff00000000000000000000000000000000000000000000000000000000925f926107f0575b505016036107c657565b60046040517f4af26915000000000000000000000000000000000000000000000000000000008152fd5b61080f9250803d10610816575b6108078183610266565b810190610517565b5f806107bc565b503d6107fd565b61050c565b60046040517f8baa579f000000000000000000000000000000000000000000000000000000008152fd5b61086d9192508a3d8c11610874575b6108658183610266565b8101906104fd565b905f6105e1565b503d61085b565b4692610568565b60046040517f0819bdcd000000000000000000000000000000000000000000000000000000008152fd5b73ffffffffffffffffffffffffffffffffffffffff7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc54169081156108ed57565b7f0000000000000000000000002a8010a9d71d2a5aea19d040f8b4797789a194a99150565b81519190604183036109425761093b9250602082015190606060408401519301515f1a90610aa2565b9192909190565b50505f9160029190565b6109629161095991610912565b90929192610b31565b90565b90813b15610a375773ffffffffffffffffffffffffffffffffffffffff82167f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc817fffffffffffffffffffffffff00000000000000000000000000000000000000008254161790557fbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b5f80a2805115610a0457610a0191610c08565b50565b505034610a0d57565b60046040517fb398979f000000000000000000000000000000000000000000000000000000008152fd5b60248273ffffffffffffffffffffffffffffffffffffffff604051917f4c9c8ce3000000000000000000000000000000000000000000000000000000008352166004820152fd5b5f80610a886108ac565b368280378136915af43d5f803e15610a9e573d5ff35b3d5ffd5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411610b26579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa1561081d575f5173ffffffffffffffffffffffffffffffffffffffff811615610b1c57905f905f90565b505f906001905f90565b5050505f9160039190565b610b3a8161034b565b80610b43575050565b610b4c8161034b565b60018103610b7e5760046040517ff645eedf000000000000000000000000000000000000000000000000000000008152fd5b610b878161034b565b60028103610bc1576040517ffce698f700000000000000000000000000000000000000000000000000000000815260048101839052602490fd5b80610bcd60039261034b565b14610bd55750565b6040517fd78bce0c0000000000000000000000000000000000000000000000000000000081526004810191909152602490fd5b5f8061096293602081519101845af4610c1f6102e6565b9190610c5f5750805115610c3557805190602001fd5b60046040517fd6bda275000000000000000000000000000000000000000000000000000000008152fd5b81511580610cb7575b610c70575090565b60249073ffffffffffffffffffffffffffffffffffffffff604051917f9996b315000000000000000000000000000000000000000000000000000000008352166004820152fd5b50803b15610c6856fea2646970667358221220f5bebb9e60fcf6a1b1c008136898261f08bbae6d7be7a7b6f4b52909817c846064736f6c63430008170033'
  is: 0x
  says: with the proxy code at the account, addOwnerAddress from the account adds a test key as another owner
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96732e45, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Live EOA (417.2 ETH) delegated by EIP-7702 to Coinbase''s EIP7702Proxy 0x7702...176c running the
    verified CoinbaseSmartWallet logic 0x0001...9e72 (upgradeable by an owner). The logic accepts user operations
    and ERC-1271 signatures only from a stored owner list: at the block owner 0 is the account itself and owner
    1 is SpendPermissionManager, which cannot sign (no ERC-1271; it can only pull to spenders of permissions the
    account approved). Moved from 7702-own-key-only (PQ-20) to rotate-signer-before-migrating (PQ-17), INFORMATIONAL:
    the code compares the recovery with a stored owner list the account can extend (addOwnerPublicKey/addOwnerAddress
    from itself), so per ''Choosing between patterns'' it is a stored-key notice, not own-address logic; the ERC-1271
    fallback to owner 0 lands on the same account and its recovery. Impact funds-locked: with real code the only
    signing owner stops counting and EIP-3607 stops sending. Action: add a passkey or another owner, or keep the
    delegation, before taking real code. Refuter agreed with no objection; reader read the sheet, no correction.'
- who: skylenet:T-01a2a69f-0114-703f-b48f-f43505647ac2, DeepSeek
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: the account''s only signing owner is itself; with
    real code its own key no longer recovers and it cannot send, so its funds lock.'
  claims: 42ede8655834c0ed91b8f0ccfc03fafc803ace3c17ee72400fde605abc4ae7a6
- who: skylenet:T-01a2a69f-0114-703f-b48f-f43505647ac2, DeepSeek
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: the account''s only signing owner is itself; with
    real code its own key no longer recovers and it cannot send, so its funds lock.'
  claims: d75301e39746d795525e4548a544aa9dee1eda61091b9425d1123d9268f3c66a
- who: skylenet:T-01a2a69f-0114-703f-b48f-f43505647ac2, DeepSeek
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the holder sends a transaction from the account address to itself while it is still a delegation,
    calling addOwnerAddress (or addOwnerPublicKey); onlyOwner passes for msg.sender == address(this), so another
    owner is added before the account takes real code, with no signature recovered.'
- who: "skylenet:T-01a2a69f-0114-703f-b48f-f43505647ac2, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With the proxy code at the account, addOwnerAddress from the account adds a test key as owner (selfadd) and ERC-1271 accepts a stored owner's key (realcode-ok); the delegation still recovers."
  claims: "a47de7c103eb6c616e2384674a6d01d25af86fd05861a9b0d05c9589983fa0d2"
- who: "skylenet:T-01a2a69f-0114-703f-b48f-f43505647ac2, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With the proxy code at the account, addOwnerAddress from the account adds a test key as owner (selfadd) and ERC-1271 accepts a stored owner's key (realcode-ok); the delegation still recovers."
  claims: "3b26bed5d0e7ba6f417366d3994c709fc42d4b5653fb4016e6aab2e54bae0918"
related: []
---
## What happens

This account runs Coinbase Smart Wallet logic through an EIP-7702 delegation, which keeps working. Its only owner that signs is its own key; the other owner is a spending contract. With real code that key stops counting and the account cannot send: funds lock unless it adds an owner first.

## Evidence

- The [verified logic](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) accepts user operations and ERC-1271 signatures only from a stored owner, by ECDSA for an address.
- Its [owner functions](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) let the account itself add an owner; called by the account, addOwnerAddress adds a test key.
- The [account](https://etherscan.io/address/0x96732e45457c78e34d02fcea65c99420dbc45219) delegates to Coinbase's proxy, is its own first owner and holds 417.2 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 184) delegating to Coinbase's EIP7702Proxy (0x7702...176c); its ERC-1967 slot points to CoinbaseSmartWallet (0x0001...9e72). The wallet keeps an owner set: owner 0 is the account, owner 1 SpendPermissionManager (nextOwnerIndex 2, none removed). validateUserOp (170) and isValidSignature (ERC1271.sol 70) call _isValidSignature, which picks the owner by index (299); an address owner is checked by Solady isValidSignatureNow (313): ecrecover must equal the owner, else the owner is asked through ERC-1271. SpendPermissionManager cannot sign (no isValidSignature selector). The proxy adds own-key checks: setImplementation (EIP7702Proxy.sol 100-101) and the isValidSignature fallback (133-134). Under EIP-8151 the delegation still recovers; as real code its own key recovers nothing, the ERC-1271 call to itself returns to the same owner set or the proxy fallback, and EIP-3607 stops it sending. Before that, the account can call addOwnerAddress (MultiOwnable 101) or addOwnerPublicKey (109): onlyOwner (272-276) passes for msg.sender == address(this); with the proxy code at the account, addOwnerAddress adds a test key (selfadd). The real-code checks place the proxy's code at the account: with a test key as owner 0, ERC-1271 accepts its signature; another key is refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 97,193 addresses run this code.
- Ruled out: the old root issue, own-key-only logic: the wallet compares the recovery with a stored owner list owner functions can extend (ownidx, sigcheck, ownfunc, ownpub, selfadd); onlyOwner passes for msg.sender == address(this) (owncheck).
- Ruled out: an ERC-1271 route for the own key with real code: isValidSignature runs the same owner check (erc1271) and then the proxy's own-key fallback (proxyfb); nothing new signs.
- Ruled out: the second owner: SpendPermissionManager (spmname) has no isValidSignature selector (spm1271) and only spends under an approved permission (spmspend, spmapprove).
- Ruled out: breaks-by-itself: the family's three replays (0xe416...a648 self, 0xb013...8eb4 signer, 0xefef...7f91 tight) succeed under EIP-8151 alone as in their receipts.
- Ruled out: unused-implementation: this address is a live account (nonce 184, 417.2 ETH); the other 97,192 accounts delegating to the same delegate are its copies.
- Copies: 97,193 accounts delegating to exactly 0x7702...176c at the block, counted by reading the code at each address at the block; the family hash is keccak256 of the delegation code (0xef0100 and the delegate); the study's family count (97,191) keyed by the delegate's code hash.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: re-filed under the 2026-12-23 ruling, then moved to fixed/ as PQ-17: the account can add another owner by its own call before taking real code; copies keyed by delegate address (97,193).
