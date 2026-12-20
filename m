Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802652;
	b=yamUZmpxlOCzx8rJKBnKRAPdCHxwU4bVGmFn6oyRw+/h48VEM6LUE5f0Jphru1SqHW9L
	 7E9b9KxrVYTQvWp8XQvpdFi0DyluacUs5Aaju/lGRTXZEaaIVgCx5s39iUyt9hyOJErkV
	 VNVl+IoCkQZz3KYaap6/kvb2qjVCi00o+L+dR/EdN+cMH35c3W1EcgzDXu9a42ZbkJl3M
	 YXIoDyrevpQkQkTJynky7totAchG4cf+fQ5fPo0+qF8wqz9G6NZrrhoikqqdABQuo60i5
	 +vORFO6JokYn/iKPLQOf9jw0AT+APwolUHLrTiyAbOGm68u2CmJ2AeOH7iT+arvawuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Mime-Version:Subject:Date:References:To:In-Reply-To:Message-Id:
	 X-Mailer;
	bh=k04aWoaCQZ5P9UU5ymh5qQ/EhptpoVFqP+VQ5wsynZ4=;
	b=rvE2ulY+Slcp52PKnW46kiFzuR1uQKRiA4MxmoOwusPN/zhvLNmIW29LbarrAk79HmVt
	 HqZvr2q0UX9K1ueLKD/wU5WEjyGsIGaYvUvLtWrlzYMCmS9QWUoT4azU/UrPy7NXsnppN
	 mNTTGnD6dcf4KtPZd2VNR3MRySdDH+aPySA+jcJHknSbArLZ+6BXY4gSPcEApNdkJBnLD
	 AXJnGNtuFPkMnH7IPwT33ms0SIzCA6lqiuq3fCIMd2Z0umTcZEQAgYdMTz/DtRh8Xpv3q
	 FhOFxg3G10a5tbj8rY64sdE60RAXcXEwtd6QhS3e1I9vZo3rAMjm4enTkbrtlvMWQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6TiG94;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8366E606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 21:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8366E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6TiG94
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so31669365e9.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 13:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797802650; x=1798407450; darn=lists.linux.dev;
        h=message-id:in-reply-to:to:references:date:subject:mime-version
         :content-type:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k04aWoaCQZ5P9UU5ymh5qQ/EhptpoVFqP+VQ5wsynZ4=;
        b=Lk6TiG94kL7nQzyjvZP67pQyy8xxJJiYckghfwWfjBAy4v7ygCFiEmAz+0fTGKHpvs
         SVWrwRneIQNQZijY6jEUGQpQj2D3yBsmTtFGSqL9dk1VAuP/bSMiSylJixESrwrWACXm
         3N95LwQ314kejo+W3dZLnqmYiWikuVmEd8CrtJKGWcC/xrT0hU5JwwMsaP+xVYn5Jxym
         oRzbLhV5q6NHmFo/Zz7PFkFbWneajRrwpiWKJJh3AJbedgA3S9K6jY1JagxWKU6/v49K
         rhG5lxPyeRXIhO7CwFPrz0MROPw6IeODjSEw4UfLqE+gt3FWcWw8O1zDezAhbAHZqLUb
         wCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802650; x=1798407450;
        h=message-id:in-reply-to:to:references:date:subject:mime-version
         :content-type:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k04aWoaCQZ5P9UU5ymh5qQ/EhptpoVFqP+VQ5wsynZ4=;
        b=MxLzJhv+U8kIZB89drRD79FbNgtwor1eE3oj4ppf0LZV/cO/KFqTnQ7UOunVs3HYrZ
         mC1vLlC5YHOUE6I/JKf2rL2gcFJlAxInlOxAIgoAoMGHv3J6sDutIelkHHFbJFsQWwiy
         D4hqxhpcogLOLuasUvNrwYsvPK8MTd0yl2FN6exdZ5fPynClAbuJtcrp7yY00mma9bAd
         XZacOtHNvlQPNnc34Ni9m/YDhRJKCzc15dTW/lbEMF+TKHW6ziDX9y4XUctM/WF0YdRT
         0rfP04uk6+6NpL7ufcqlcHtK0MiBHuaLhr9faujqvl47eBMc+/HnyIMkuDTKPpavRIg7
         qZnA==
X-Gm-Message-State: AB4q+uEhMDCq6kURc952hlO7/3s5+sGPAn4tHAxudsiwr5R1h1CFG0lk
	TfMq+/kZsAYVOrgooRb5+89Yhwz1/xYsJTKKxWp29IgN37ePAxp3s8zvSglJVQ==
X-Gm-Gg: AZFdTZdP+GH60YK+2pWz9ZoC+G4Bl61h0kR6gN3UvCf//9ul+ol/NR9nwfGteHoI5ly
	3fHPbC1woENp/QFdK5LAKDyhrhGgASR5QpYC6jx0EEydJD5MNt/Ari/8lRd709Y3hEvM+8N5IQt
	eLPC1reZlHET6WLmc9QnyPAvW7BfRXjwJeLW4SL1qtY99GptNWLIxBb2HU8XEZxM4fp9zLsyagR
	XByAayFhG76GnQ5a1KgfFQb9jyBoayCp0ehGIY4J0S7KNBfSgYkzSLY/Obpq70kPeZANPKUtyak
	htLvKrhj1JUIdhvEC4gT1dcSyeHYLXZdSxOJ95IgbqKMQfSLUTaRQnVVtnxyeOP0xnBEy9IN03i
	P/BJgtyRZ+yoCFQ+n8PqJiJFW69SnVXnol2nYMXpQ3MY7RoLrREYcF14eYr2E8PO6RTb96ZbdtJ
	JpTMXWC7mBtABzr96joOKte0Ls3VJmT5eJYIuqfx2vyAXXKAmkX1KMqhVk5RO1Pq711vPV56GNf
	JWqsSCzJCjMm+GFFYY3lgh3r5PMwlQNm6lA1v6AFvk4/oWknjxoxzzifU14ytaDS6sMFBoD5/iQ
	IlL57pWdRNyzCAqRxsiSCE3GnbHfqcQlgRt/ajmTopjaowZ68fL26Luo8xdD0uhHy67n
X-Received: by 2002:a05:600d:e:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdb2e499dbmr69066235e9.2.1797802649841;
        Sun, 20 Dec 2026 13:37:29 -0800 (PST)
Received: from smtpclient.apple ([185.223.7.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm153969235e9.9.2026.12.20.13.37.28
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 13:37:29 -0800 (PST)
From: =?utf-8?B?R8OhYm9yIFTDs3Ro?= <tothtechnika@gmail.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_E84058CE-AE18-4818-8D89-F8913569ACB4"
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v3] ALSA: usb-audio: Add native DSD quirk for TT-DAC
Date: Sun, 20 Dec 2026 22:37:18 +0100
References: <8887CFEF-3888-4DC8-B5E7-2823B9252218@gmail.com>
 <sashiko-outbox-280673@kernel.org>
To: sashiko-reviews@lists.linux.dev
In-Reply-To: <sashiko-outbox-280673@kernel.org>
Message-Id: <AC36FC43-D06E-4B04-80DA-4E0EDA9B4046@gmail.com>
X-Mailer: Apple Mail (2.3826.700.81)


--Apple-Mail=_E84058CE-AE18-4818-8D89-F8913569ACB4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi,

Thank you for the review. v4 is attached: it uses QUIRK_FLAG_DSD_RAW
instead of the altsetting 3 case, and the changelog no longer contains
the greeting and submission notes.

Thanks,
G=C3=A1bor


--Apple-Mail=_E84058CE-AE18-4818-8D89-F8913569ACB4
Content-Disposition: attachment;
	filename=0001-ALSA-usb-audio-Add-native-DSD-quirk-for-TT-DAC-16d0-.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="0001-ALSA-usb-audio-Add-native-DSD-quirk-for-TT-DAC-16d0-.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=2027ede29ee1cbfef2415825a88a59139528b18994=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20=3D?UTF-8?q?G=3DC3=3DA1bor=3D20T=3DC3=3DB3th?=3D=
=20<tothtechnika@gmail.com>=0ADate:=20Sun,=2020=20Dec=202026=2022:35:21=20=
+0100=0ASubject:=20[PATCH=20v4]=20ALSA:=20usb-audio:=20Add=20native=20=
DSD=20quirk=20for=20TT-DAC=0A=20(16d0:15a4)=0AMIME-Version:=201.0=0A=
Content-Type:=20text/plain;=20charset=3DUTF-8=0A=
Content-Transfer-Encoding:=208bit=0A=0ATT-DAC=20is=20a=20USB=20Audio=20=
Class=202.0=20DAC=20with=20an=20asynchronous=20explicit=0Afeedback=20=
endpoint,=20based=20on=20an=20NXP=20i.MX=20RT1011.=20Its=20USB=20ID=20is=20=
16d0:15a4.=0A=0AOne=20of=20its=20alternate=20settings=20is=20a=20native=20=
DSD=20format=20(Type=20I,=0AbmFormats=20=3D=20RAW_DATA,=2032-bit=20=
slots,=20DSD_U32_BE=20byte=20order).=20The=20clock=0Asource=20is=20set=20=
to=20the=20DSD=20bit=20rate=20divided=20by=2032=20(DSD64:=2088200=20Hz,=0A=
DSD128:=20176400=20Hz,=20DSD256:=20352800=20Hz,=20DSD512:=20705600=20=
Hz).=0A=0AWithout=20a=20quirk=20the=20format=20is=20not=20exposed=20as=20=
DSD,=20so=20players=20cannot=20use=0Anative=20DSD=20and=20fall=20back=20=
to=20DoP.=20Set=20QUIRK_FLAG_DSD_RAW,=20the=20same=20way=0Aas=20for=20=
the=20other=20devices=20that=20report=20RAW_DATA.=0A=0ATested=20with=20=
native=20DSD64,=20DSD128,=20DSD256=20and=20DSD512.=0A=0ASigned-off-by:=20=
G=C3=A1bor=20T=C3=B3th=20<tothtechnika@gmail.com>=0A---=0A=20=
sound/usb/quirks.c=20|=202=20++=0A=201=20file=20changed,=202=20=
insertions(+)=0A=0Adiff=20--git=20a/sound/usb/quirks.c=20=
b/sound/usb/quirks.c=0Aindex=200b325ea..da2713d=20100644=0A---=20=
a/sound/usb/quirks.c=0A+++=20b/sound/usb/quirks.c=0A@@=20-2738,6=20=
+2738,8=20@@=20static=20const=20struct=20usb_audio_quirk_flags_table=20=
quirk_flags_table[]=20=3D=20{=0A=20=09=09=20=20=20QUIRK_FLAG_TX_LENGTH=20=
|=20QUIRK_FLAG_CTL_MSG_DELAY_1M),=0A=20=09DEVICE_FLG(0x16d0,=200x0ab1,=20=
/*=20PureAudio=20APA=20DAC=20*/=0A=20=09=09=20=20=20QUIRK_FLAG_DSD_RAW),=0A=
+=09DEVICE_FLG(0x16d0,=200x15a4,=20/*=20TT-DAC=20*/=0A+=09=09=20=20=20=
QUIRK_FLAG_DSD_RAW),=0A=20=09DEVICE_FLG(0x16d0,=200xeca1,=20/*=20=
PureAudio=20Lotus=20DAC5,=20DAC5=20SE=20and=20DAC5=20Pro=20*/=0A=20=09=09=
=20=20=20QUIRK_FLAG_DSD_RAW),=0A=20=09DEVICE_FLG(0x17aa,=200x1046,=20/*=20=
Lenovo=20ThinkStation=20P620=20Rear=20Line-in,=20Line-out=20and=20=
Microphone=20*/=0A--=20=0A2.43.0=0A=0A=

--Apple-Mail=_E84058CE-AE18-4818-8D89-F8913569ACB4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



> 2026. dec. 20. d=C3=A1tummal, 22:32 id=C5=91pontban =
sashiko-bot@kernel.org =C3=ADrta:
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ALSA: usb-audio: email greeting and submission notes in commit
>  changelog
> - [Low] ALSA: usb-audio: use QUIRK_FLAG_DSD_RAW instead of hardcoded
>  altsetting 3
> --
>=20
> commit 62b64331f48ae9163216a7ed798ba63a670c30d2
> Author: G=C3=A1bor T=C3=B3th <tothtechnika@gmail.com>
>=20
> ALSA: usb-audio: Add native DSD quirk for TT-DAC
>=20
> This commit adds USB ID 16d0:15a4 for the TothTechnika TT-DAC to the
> altsetting 3 switch group in snd_usb_interface_dsd_format_quirks() to =
enable
> native DSD_U32_BE playback.
>=20
>> Hi Takashi,
>>=20
>> Sorry, v2 was damaged by my mail client (line wrapping and tabs
>> converted to spaces). The correct patch is attached as generated by
>> git format-patch.
>>=20
>> It adds one line to snd_usb_interface_dsd_format_quirks() in
>> sound/usb/quirks.c, in the altsetting =3D=3D 3 group:
>>=20
>> case USB_ID(0x16d0, 0x15a4): /* TT-DAC (TothTechnika) */
>>=20
>> Thanks,
>> G=C3=A1bor
>=20
> [Severity: Low]
> This personal greeting and v2 submission note are above the patch =
body, so
> git am will record them permanently in the commit changelog.  Per
> Documentation/process/submitting-patches.rst, correspondence and =
revision
> notes belong below the --- separator.
>=20
>> diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
>> index c6dbe5457e7fd..5ffe27b69d9de 100644
>> --- a/sound/usb/quirks.c
>> +++ b/sound/usb/quirks.c
>> @@ -2302,6 +2302,7 @@ u64 snd_usb_interface_dsd_format_quirks(struct =
snd_usb_audio *chip,
>> case USB_ID(0x16d0, 0x09db): /* NuPrime Audio DAC-9 */
>> case USB_ID(0x16d0, 0x09dd): /* Encore mDSD */
>> case USB_ID(0x16d0, 0x0ab1): /* PureAudio APA DAC */
>> + case USB_ID(0x16d0, 0x15a4): /* TT-DAC (TothTechnika) */
>> case USB_ID(0x16d0, 0xeca1): /* PureAudio Lotus DAC5, DAC5 SE, DAC5 =
Pro */
>> case USB_ID(0x1db5, 0x0003): /* Bryston BDA3 */
>> case USB_ID(0x20a0, 0x4143): /* WaveIO USB Audio 2.0 */
>=20
> [Severity: Low]
> Can this use QUIRK_FLAG_DSD_RAW in quirk_flags_table[] instead of =
adding to
> the hardcoded XMOS altsetting =3D=3D 3 switch block?
>=20
> Since altsetting 3 advertises UAC2 Type I RAW_DATA,
> parse_audio_format_i_type() already sets fp->dsd_raw =3D true, which
> snd_usb_interface_dsd_format_quirks() handles via QUIRK_FLAG_DSD_RAW.
>=20
> Hardcoding the ID here skips the fp->dsd_raw check (making it brittle =
if
> firmware changes altsetting numbers) and prevents overriding the quirk =
via
> the quirk_flags module parameter.  Adding DEVICE_FLG(0x16d0, 0x15a4,
> QUIRK_FLAG_DSD_RAW) to quirk_flags_table[] would reuse the generic =
path.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/8887CFEF-3888-4DC8-B5E7-2823B9252218@gmail.=
com?part=3D1



--Apple-Mail=_E84058CE-AE18-4818-8D89-F8913569ACB4--
