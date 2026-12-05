Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499099;
	b=SJsG0IrEBmWYddVPtt32xdpmfg1ipr+nN/w3kyu+tujgYVnoFXSObsHHC67yV3mE3OuV
	 RzOJlTZOM/GqEzr8Haw1b4aBEWzNfnC+hwA16Z0LWskpfpgXi7Na2qXHy8NWEvARBhZWL
	 JMwE7ybGsLiitcsB1ExH1A0n8GR4AxI5WYeDAbYA0n0prw0IF97w6zMa7omAK141kKQju
	 XMWrNU/YYobM0BOpBDLu/6bpYnDAX0Shf0aC+7inSKYUAVKftZe0RJbW5QT2I96WHKsLi
	 FFCyPTSSmESrhUnmGFnsdH06MC0ki4k6xi1XBwXHvmdEg/gyVBPzdIKFvDE891ffTrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499099;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=cDewtvXAqGehi5DU7gOGdPqskigDRpghAV8PkwiyGvI=;
	b=43fML5AXI9VHzs6i5f0prkaYC7bucKTxMe7WY2u++6wFN+9ChYJOqD9BARVqSBOYWakb
	 8iwMP/5ZkQL5cZgEAb7A44VuCB/UpRnP1YXjf+ZghX8LoEcKphGetbyMSwpYO3iAWT8+m
	 APKxau6ENu6ajxvMSk4CG7eV3XzdoNvdzZ8RrS+pE7Mx43jSMUU9NjI/RZUVrEtlOuJm2
	 RbJ+xVL+W7lWmdFHbTJO5i/Yp1d2RpUhQYYZ7z6HvMOZP2/AYbX/Jb5KNwuExUeihgAAo
	 oBIHTZs4vpPja9zZSxdXaLiXL3k3RtM0KbzJA8+Fj1IKcaSDz6MofPjBa0KmYVjCwUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VztT2Be6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48591606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 19:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48591606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=VztT2Be6
ARC-Seal: i=1; a=rsa-sha256; t=1796499098; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bo0yqU6rtTeU/m3Ssixn9oDWJzkvRJRw6iu6p0TM9T0X4q0vD0DNfMovr91oWtC6uLV6pKBe33ThBNuKr00p5LyqHWDH1TA8zVM2QihNi8bKREGc9/tfw4lz7EIaN5cmOwmqAFLSBcAsUGxd7o0ozaCCN8neNiNMBUGe5ZCJMDQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796499098; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cDewtvXAqGehi5DU7gOGdPqskigDRpghAV8PkwiyGvI=; 
	b=JSr+C2vvpoccAu4Rc75N5XIPnxu7g97FlwTSH5A/IOz0bJniAVv/5hReSSrXlQ6emrkdew+GRGeDdU130aqniAwz2g+/G56rmB/h/AyK1RiQ4SFML5vweC9iwjyLuphNZhSHVEy59IlttwyhEUEnxgF7p7Ivs6cthFZDve216R4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=VztT2Be6rUQb3fLU1tsuqwmI3Dz/g9lPWPbpu57NiGzmWaz7cGEPdAI1iMuH8M8sHm5YCX3H+kGKZZM14kmYfrUGt42cnTaMd5+jqL+fA0i83EvOImLaE/XZsf+aytzw9vzzl+tHsaVLLEN8wfJChfcNYUhm9G2XXnSkQmsnQpCoyq+C1Vf/JiKm0bpBv/sV2xFXV8TLwwtU8UjhSF7AVXvPzPMy+KQWzWzWk14fmp9Pec8JotkgfhaUdnTmFWrUGxtu1xVxEHIxNY1CEYLQbfDEO38HXqDPHtIY66sWto/gLgtdAAyWr6+nb6MTKLS6iPJPIEVIPvq02uvL1lN5TQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=cDewtvXAqGehi5DU7gOGdPqskigDRpghAV8PkwiyGvI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796499095255523.0709622913165;
	Sat, 5 Dec 2026 11:31:35 -0800 (PST)
Message-ID: <62a42c98845e8f9d02008479a6d4c527c4c7e458.camel@rong.moe>
Subject: Re: [PATCH v7 03/13] HID: haptic, multitouch: Check haptic
 prerequisite properly
From: Rong Zhang <i@rong.moe>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <sashiko-outbox-251844@kernel.org>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
	 <20261206-hid-haptic-kmod-v7-3-3eea47035836@rong.moe>
	 <sashiko-outbox-251844@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:26:08 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi All,

On Sat, 2026-12-05 at 19:03 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] HID: haptic: commit message misstates is_haptic_touchpad and
>   pressure checks
> --
>=20
> commit 6712e64226c13489743efd6a2bae216176bd137f
> Author: Rong Zhang <i@rong.moe>
>=20
> HID: haptic, multitouch: Check haptic prerequisite properly
>=20
> This commit caches the first valid HID_DG_TOUCHPAD input device during
> pressure unit validation, rejects mismatched pressure annotations or
> duplicate touchpad devices, and restricts haptic setup and runtime callba=
cks
> to that device.
>=20
> > Reject annotation mismatches and duplicated HID_DG_TOUCHPAD input
> > devices to address the first issue. The annotation mismatch check only
> > compares unit, logical_minimum, and physical_minimum to adhere to the
> > previous intent as much as possible.
>=20
> [ ... ]
>=20
> > With these, the td->is_haptic_touchpad is converted into a one-way
> > (false =3D> true) flipping manner. The MT_CLS check is also removed in
> > favor of the prerequisite checks.
>=20
> [Severity: Low]
> Are these two descriptions in the commit message accurate?
>=20
> td->is_haptic_touchpad still flips from true back to false when a later
> HID_DG_TIPPRESSURE usage is rejected in hid_haptic_check_pressure_unit(),
> or when hid_haptic_input_configured() returns non-zero in
> mt_input_configured() (such as a touchpad without haptic trigger reports)=
.
>=20
> In addition, hid_haptic_check_pressure_unit() compares
> haptic->force_resolution against input_abs_get_res(hi->input,
> ABS_MT_PRESSURE), not just unit, logical_minimum, and physical_minimum.

Whoops, I forgot to synchronize the commit message when preparing v5. I
will fix it.

Thanks,
Rong
