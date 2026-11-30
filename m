Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002143;
	b=RPphAzYveR+eQGYk9N0u7iE54rweAtIfgea0zfp03gqCS5yAosQix3NLZlgexqoCM7CR
	 oy9m5Mw7mwFeJELOMmOi89ENmQ+lDDrv8OmRL+g5eZVC05b8cZLhL8iamcNVqUsqqSIG1
	 n5H5iidhcgpt4ojjXDpun2z+dVofXvsk7l0k9eCmEM082TJ4Uzcw06+QpW6RvNpY4dG+4
	 fZ/D70omemYeCOoGfdd4xHzYEJuUaQctY4EAuxJjk6A+dq+HrEO7tt10/0SXjLpJ3MldK
	 L74Zs2xBfzwMWXKnpKktRhoVV8dXNKE2V3XvnvBqxPRb+x+Vopyt7szFXmsykm5Bttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002143;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Content-Type:Message-Id:Cc:
	 Subject:From:X-Lms-Return-Path:Content-Transfer-Encoding:Date:To:
	 Mime-Version:In-Reply-To:References;
	bh=KJNck3LvGpxNPVzCzo7Z14roP0LKq1TA3aIn7f9jMeA=;
	b=F8eNKH+i8+WauSptJALBHzlaF2Q6ZPa1GX1BUxlegu/D3QbYxNtBLVRno+UCOoTxHiD3
	 OVz/fK/3XFQ2yAPZ54fk6JP3k9YDKn8j5nEaIXVSQpIB+EX+2jLnJ85q5S2g/nwvs3A2/
	 zdHkrPk4sV9R8SNH7DE4J9mFgMVlkuA5fWuFNxCzdTsM2wwexqx2pwe80NS6jpAOF4mP2
	 Zd2v8uFbMraSJAqrP7quQnm7k6+1yDJt/kEZOgByJZrgC0dPwrkMFNcbsPFI0t2fzWW9T
	 F/nbefd6y7dMZkW1DS3AFaSUZ/iOEKMux7O3ddBgjnPeWPzJPZLTKvBUxLgoRr6NMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367C0606A33C
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 01:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367C0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1404464|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00156472-0.000309474-0.998126;FP=5578541903999952802|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kCt.wjJ_1796002131;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kCt.wjJ_1796002131 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 09:28:51 +0800
Content-Type: text/plain; charset=UTF-8
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.e8382578.253e.4a60.8b71.c6dcd2f9e561@feishu.cn>
Cc: <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup
From: =?utf-8?q?=E7=8E=8B=E5=AD=9D=E9=9B=B7?= <wangxiaolei01@kaihong.com>
X-Lms-Return-Path: <lba+16b0cd151+a55aac+lists.linux.dev+wangxiaolei01@kaihong.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:28:48 +0800
To: <sashiko-reviews@lists.linux.dev>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <sashiko-outbox-234717@kernel.org>
References: <20261126035420.1836760-1-wangxiaolei01@kaihong.com> <20261126035420.1836760-3-wangxiaolei01@kaihong.com>
	<sashiko-outbox-234717@kernel.org>


> From: sashiko-bot@kernel.org
> Date:=C2=A0 Thu, Nov 26, 2026, 12:02
> Subject:=C2=A0 Re: [PATCH 2/2] pinctrl: rp1: use pinctrl_utils_free_map()=
 for map cleanup
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>
> Cc: <linux-gpio@vger.kernel.org>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: rp1: missing Fixes trailer for CONFIGS_GROUP map config
> =C2=A0 leak
> --
>=C2=A0
> commit 1a3cbb21b3f3fd0731c811def787e2db607e8aeb
> Author: Xiaolei Wang <wangxiaolei01@kaihong.com>
>=C2=A0
> > pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup
> >
> > The rp1 driver open-codes a dt_free_map callback that frees the config
> > arrays of pinctrl maps and the map array itself. =C2=A0This duplicates
> > pinctrl_utils_free_map(), which the pinctrl core already provides for
> > exactly this purpose.
> >
> > The local copy only handles CONFIGS_PIN maps. =C2=A0Because the driver =
can
> > delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> > maps may also be produced, and their config arrays would be leaked by
> > the open-coded version. =C2=A0The core helper handles both types, so us=
ing
> > it removes the duplicate code and closes that leak at the same time.
> >
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
>=C2=A0
> [Severity: Low]
> Since this fixes a memory leak of PIN_MAP_TYPE_CONFIGS_GROUP config
> arrays, should it include a Fixes tag?
>=C2=A0
> =C2=A0 Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinm=
ux/pinconf support")
Agreed, it will be fixed in v2.
Thanks
Xiaolei
>=C2=A0
> --=C2=A0
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126035420.18=
36760-1-wangxiaolei01@kaihong.com?part=3D2
>=C2=A0
