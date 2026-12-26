Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308287;
	b=TXInq9A1vQFuODjMPdavVdVcogH/dBmlAMV+8pfD/R/6nzS2UuiRxCkdiuDReg6wlrBM
	 5LlJ6aG5803eonLh6liYWis/jQO3xZD7FZovIUc9qFcImkgn1J/0C7Nl8SO2xWgg37ytx
	 wEby8hJIe31/XFuGxiM/4ULGq+gKGqzLeRGjvYs8wvy3H3oN+q2hx3Ar94F4I7ZQry2qT
	 QDy0dtVuRZEou7COlnQjS12WohbS1d6djP48ZfgkKPq/jGj/anow17z8wor1B9OhHbiRW
	 74m3r7kRtm/IWOkkcTJQdJRhvkw/rZynvl2bqXQjopmW26VWHtu9tt+tVNTf1gi8wwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308287;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bTEPXHiUBg+vFGYPjJEdLJjRi1alhyigKgPxAhu0sSg=;
	b=vaXNTr3IsSBAJShR+8T9G0ta9+Eegb33O94vsIFBEMDSw/+az3RtZiyc4J/IMbbrttLI
	 7v1j6G7BQdnb2p6eMxvI3Pl0cutRmPKyMJzgdiDCIqCR4yt7I1pkOh42YaQQN7ZqLVbY8
	 52rUmwvL7jv0kPaxTqKtMGxtm8eB4l7tmkM/T7FgjiAUv/Y8O4mm5sH5mUIGQDf9DxKwQ
	 Qw/jFdC1QvEbzItFabFS/jRiHJJ4p+g9pRDSgYLrPOiorisPW+haKp0IN6R7oNIc8MNaq
	 KWXl/icHGe8ZDOF6P+zcT5iaQqQJ7pkqnkofZusxdMl2VjfLPL3n7aCnq8yHQOnI3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=eIXR67X7;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2579B606A323
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 18:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2579B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=eIXR67X7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798308283;
	bh=bTEPXHiUBg+vFGYPjJEdLJjRi1alhyigKgPxAhu0sSg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eIXR67X7wbgUZLeHpuDgnIrvuOImbBtb6YoQk7eI2X5XNyIVG/p7LYQa5ZKE4Prjl
	 b6aUNks+5MEtOfepqnmrbByq7LOKddDHcZHhNkbyLhgpfHiTyIbL0MmkIlh7truQnt
	 dwWUg0jqA4k10zERynvZqUq2i40AzwV3oaUj/OKs=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 1290BCB0; Sun, 27 Dec 2026 02:04:41 +0800
X-QQ-mid: xmsmtpt1798308281t6yu3dmvy
Message-ID: <tencent_CE727716CC93B94C65F98B991DB90A1BC00A@qq.com>
X-QQ-XMAILINFO: MwBdWHbzGTf0ZPIbfEs2RxyjIFTKYVk7DQBFSkQOjW60YUFM++N5ROOn+6docm
	 H91nsLOMkvH1X1gMkvfBjBNbxxpS6kZEbH+Ct5GTFzjZbrsRM48tlIBopue0G89T4Lwxys7qPHhW
	 CaeQjFZOPCD1T1hsLtH4DFRuGheZNY6mmX9/fMOdydOuran5pd9QesagDMVx69dG5deSctPZr3oG
	 wqenqLIMItRJpACOJVE748oj5IgUkHB/xyS4UnmZxsinNE9Okqj/0jCku0SowrmhrAuH7A8W5Wf1
	 Zl+bveOr4XwEQnKNf6U65m/s8766WSOM97mS2UShElAjdhAskZqsuN9t7eWXm3mstkXi8U2jNeb1
	 TUL7OpWGGpNTEfolrudWqwkJE/76a3q3hfwXUqoPdhsu99H4Vn94fr9hKt51KZqtOPILIsum4Qr/
	 sQjnp9SDxzo+xhaIy7KvaOdxVqJ/S+SAwjF3Wnh2qjZ5+t7nNdgzBlOBgzP42auVRbBR5Lt9OMK0
	 3Dx070TopgWtrMvxfm/6tk5OVU1XrS9aW3c+8i38VVZl1lPfdPc57/wW+uaMCJNy5NzsjriNVhSQ
	 s9+Xy5WzJEKfPgK37eJBRqqhs5SqE2uWkEGmob9CWFDh1cWjL8oxV1oFfSCEZ23nK4Z3UFOnZdaF
	 AwSn1yqHAj47B7VsZc5d076dbpY8+fhxpViB/y2Km1cd6G/L1lgAcECREUFAcDeQyUyllD0X40Bb
	 wTV+Yz8ogdUPodSYgyqZpOt+OcMAh+B42qw8MF5smP/AIxNjoKVn/AhP94W5LTIwHwNtcClTcVcH
	 GI4ZM556FrrnqP/vpJmDbfVqenP/V82FK7PRNDiu7XiPXkQ/rhr/9JPlKUkw8pY5K0rumsxeHu/R
	 44EdONL7uDE0txsts2vglNlzAGvhWi32I2GQ5iWpY+YFWJe+d1KiSKNC5RvWkxKtiib9zpzsUZbW
	 3L1XhOSQ4cj1R1frn0WZsvMMdKEd86NmuUrhke/0CINaAxxA8/jFdKgy7R5fIbejEpFwBhmBv0E1
	 JozvdGQiHFmDuIUUk72hU0HmJ3hpmHlx0CTVWew79zm8dwyXN+
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
Sender: pnut@vip.qq.com
Date: Sun, 27 Dec 2026 02:04:40 +0800
X-OQ-MSGID: <473c5989c52da1cbaf077ab1e8cb524a@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: sashiko-reviews@lists.linux.dev
Cc: Heiko Stuebner <heiko@sntech.de>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Yan <andyshrk@163.com>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook
In-Reply-To: <sashiko-outbox-288658@kernel.org>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
 <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
 <sashiko-outbox-288658@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

> Should this connector node specify pd-revision for the HUSB311?

Thanks for pointing this out. In our earlier physical tests, the
GenBook reached rev3 SNK_READY at 5 V / 1 A in both plug orientations.
Those tests did not exercise Get_Sink_Cap_Extended.

The binding describes the HUSB311 as a rebranded RT1711H with PD 2.0
support. The rt1711h driver leaves extended messages disabled for it,
but TCPM can negotiate PD 3.0 and try to send an extended response.

I propose adding this line to the usbc0 connector in the GenBook DTS.

        pd-revision = /bits/ 8 <0x2 0x0 0x1 0x2>;

Would you prefer this connector property or a common limit in the
rt1711h driver for RT1711H and its PD 2.0 variants? Can you confirm
that PD 2.0 v1.2 is correct for the HUSB311, in particular the last
two bytes (0x1 0x2)? The binding specifies PD 2.0 but gives no
version number.

I'll wait for maintainer feedback and retest both orientations and
dock operation with the agreed change before sending v4.

Thanks,
Ruiqi

