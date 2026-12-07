Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638443;
	b=qdpSTfghZhExm4JvvKRlXbtKjCG5DThzV4Ox2z31gfSh044giXIcJQt8Ipy7gIV7Lfms
	 NFidWVL5CaI0+RObW2JgHc1e5xASsLTuAPgYNfTp50SVW98xkrJPdTEcuN5DBDh9L9R/p
	 KhH/21JrsQoPwIErn/evWwXexAl9ZG8HEfsP642WNMzyuhvNlSZRNwCk+X881tfZFTmrn
	 B9FJEqpMRpAMawgL569smbhwgDQV3nDITP9cXnQ2Cce2a153VRDMFAEeJmU2c07klSdq9
	 BnUV9krX/flKMkIYShZ7SQ+L0LBGQsMr0+KP/+Ei8eqxCIz7Fyw9eJbbkA+krCiAN+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
	b=JMANkoJgN1WYpRl2IJEz0IvS7BkLF3Xs2/2gksEhXgSw3xOJc/8MLvbJ6C9Tj+o0Nn7V
	 CBonJD1/vJHSP8/lVraY0nyzdfRtPBRzvGtP7lHN48YBthW1TmTaFU4HTDb6VWD0ds/fG
	 TcCfCrDbqmxsz1/firxuHoFCUzxLYcjs+NDKdbBXXlUvSq1l0HTAfO2ZBAqITgdoEICba
	 6yYCUeK19i+P6xBKewiNqq7X0BalnsMzNGlfXOJKpOlbcct7a28oSuf0fmRXBUifdbjUN
	 gahuJqjsCsiKfITtH6zXUBlXuzQbC2CghrX9tqJSGsNLVYfLycLrohwA68QSN96Zskw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DKYek6Uk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE0D606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 10:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DKYek6Uk
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55435ba668so202306066b.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 02:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638442; cv=none;
        d=google.com; s=arc-20260327;
        b=Kikb+Me1wEetw6Aunn71DSGZv5dFwCD58M8X3yCnduNZLbvkWJOb6i0EllxECJu/9U
         raFBdODxK3CGlkDD4CQ7EpV+sT9jr97FSldmcp/gndYG9Tfs3JryTYrGOLliVemxIjr+
         aQpZEfN93jVLhsQb6rGsRb0ExxXzTw4RsQQ+GWIG63uvgd7X5vt+Xkx7r/nezKNZS+wz
         kO07zCmjEIPwVXhbSFZUJS4p10LKk2jmT3On40kVAi+q3wIsIR+70d9RJVBnxEqXyk2Q
         qXqah1IteUkr6THYvuaCASm2OaJJXGyEm/HXpAOdzbH9fQ5CF2I6ulphLY5F6MM3zVtk
         c2/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        fh=LpK3epLbhZ/TjC508OlHwyJhGbjeURGB5DEKUIozTSs=;
        b=AwlcptuQBK8oh0YfvFI4HuZtPpZqBKzbeFHWqNfEUVjtnaV0LMtgm25MghfLnPoWQZ
         cwpOM7xCFYYdPb+imoEQo7vAUIaeBXklgy4jIdaXE1aTBhlyplzqKpQ2hxt9+b4H8lTO
         Vs0AakFjIBghgs8bbYzBG7I7SZ28uYpC5DbJYWUTZ7sK+AA+PVrBwpw8kS5Gp7M222yi
         VkoAPKQTCOjxuXuLQZqE4Xj0QxVXwuO7lOxl/KYDQDuAgOFLOGeHKyOsQ0tE7PgCH5rJ
         HMavnjcLcuD/nEsrvIHJBaJOiSdF+y2o2PFMkdEz4exUmw3g/AI9rylgXYJsDsnEUi27
         TZJA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796638442; x=1797243242; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        b=DKYek6Uk7ghGVbef0E/wxrKubGx3B/wx0pgbdpwEVdyCKsszRVS3276eGW3dGb2XQn
         PcpxIZJ22aoKc2snGiMNU/OPavGwAswUU0pcOu1aUGVbOxv/Eehoh6kcnCTUe/vIqc4k
         HZTrJhdOt87hq2ZGoHrH8w2mSXX/6h8y+Qb0nnXR5lRhkvhjBTWwbU85bGoaCCobiW1+
         ls9PXxpe4FfUJmLvzLMbskWi6rKDn8o0hsUJsJm8U3AwMthQY7RgkraZMEuIg/du5B4q
         w/w8jOHMDJdRllNMF0BZAPnLqJciDHxkr2OTMR5W45yUTIqSwLzBwz3yKaBDXQ+u38eS
         lzQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638442; x=1797243242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        b=bs4KuC+1MAmqYQ9/ZrS07sRBRGE6Yh94I0yv8kJbm7xY7GQKrOEtfT8bDSadcmGgSz
         obatdApUekFwLWir3Skv4rV2ztpyB0pHZvkdYF63506SQYwtGOi4lXidtVFWRpO1NQyf
         A43GiI8fznaJ1bI5175G976oeEFJmM0cOeBCoa8gQ2cauRTa8BdREWUAySlApY7sJsIs
         07GErIaX0D6CxQ+PAoatpNMGxaH8NYZ2WPUyD1aUuGIA/tS/JsFgHmiQF3YgLCqmqMV7
         lw9x5sYn936bx18HfsYzSGsqsI2dbLAJAIYLhNBPIRjMcS1Ho+ENdwfYhs7cS2xYaYxX
         aTXQ==
X-Gm-Message-State: APuU4Z/krt9HubarBdnPZfXs6msjIUjoJffE/aL2GsWKBQEEIshsMlbu
	oB0VY1gCqK0t+Sy8aWX6fIPjxfo72cwfZDUDyabiO0aU36HQQOWdX4R+PEWs0HrwOI1lDLJ3Rgm
	q0HhHhSWVCi0fLiKB3iUk092ang/lSCv3UtPIdZUIAJIne/fdO066a74=
X-Gm-Gg: AZFdTZcrzLofnQnAR3eWOpOG34VktIqfktbZCtMqAbS6LgL01/32LXUC9y2Oc1MGa8r
	CLhCqyCeX4DP2t/Z4IycT4J1dZkJ7NsvVumncd6E6ihcORW06kWt6Mw7k+qlNNoazOlCeeFd709
	NonjS+wGk9DYK/BHW0zf1ED+j7Np7TV+XlSLYdLrzEQBp6XnB87/FaAq03BgNJB+STJhQKsdCHU
	d3TREvDQWBr7awny2HqmZ6Qvz+PM5WgQtlMKxQIj+/hcJDf+9f7Xuv/kFHoWssE8TO24Kt5XVV0
	c9hkqNy5auZHa1sVWJWPldacUrx9HweoqJxu4b+PJCHH+4nbS7nFta/7E9CsRKdgqJ6Yv/n1jkA
	eClHgwhLNLTj5aBhvLwT4RQ0zaWgZS+mnw7KSOTjGlGsvWsCs5IyXSDi2AR6LVqG6kfYkAA==
X-Received: by 2002:a17:906:994d:b0:c52:75eb:b444 with SMTP id
 a640c23a62f3a-c5275ebb74bmr367035466b.12.1796638441209; Mon, 07 Dec 2026
 02:14:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
 <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net> <sashiko-outbox-253722@kernel.org>
In-Reply-To: <sashiko-outbox-253722@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 7 Dec 2026 14:13:53 +0400
X-Gm-Features: Aa3M54pwnOx06dwgQUvBnrcC9sh92_UouLe8EhBeM6VyStF8OglvWcdHYNyohoM
Message-ID: <CAKTNdwEQv9RN72V+Lk7cH7H+hiU9UAvzhrvaQapgZ26S8j1LVQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: power: supply: battery: Add a
 charging temperature range
To: sashiko-reviews@lists.linux.dev, Sebastian Reichel <sre@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: power: supply: charge-range-celsius fails open
>   in chargers
> --
>
> commit 82301d24d5262f5f4f7608844db81866ca924dbd
> Author: Alexey Charkov <alchark@flipper.net>
>
> dt-bindings: power: supply: battery: Add a charging temperature range
>
> This commit adds charge-range-celsius along with alert-temperature
> charging current and voltage properties to the battery binding, and
> redefines operating-range-celsius as the discharging temperature range.
>
> > diff --git a/Documentation/devicetree/bindings/power/supply/battery.yam=
l b/Documentation/devicetree/bindings/power/supply/battery.yaml
> > index 9575ee1491bb2..6c034609621fe 100644
> > --- a/Documentation/devicetree/bindings/power/supply/battery.yaml
> > +++ b/Documentation/devicetree/bindings/power/supply/battery.yaml
> > @@ -111,11 +111,20 @@ properties:
> >        for each of the battery capacity lookup table.
> >
> >    operating-range-celsius:
> > -    description: operating temperature range of a battery
> > +    description: operating temperature range of a battery, in which it=
 can be
> > +      discharged. Charging may be further restricted by charge-range-c=
elsius.
> >      items:
> >        - description: minimum temperature at which battery can operate
> >        - description: maximum temperature at which battery can operate
> >
> > +  charge-range-celsius:
> > +    description: temperature range in which the battery can be charged=
, within
> > +      operating-range-celsius. If absent, the battery can be charged i=
n all of
> > +      operating-range-celsius. Outside this range the battery is not c=
harged.
> > +    items:
> > +      - description: minimum temperature at which battery can be charg=
ed
> > +      - description: maximum temperature at which battery can be charg=
ed
>
> [Severity: Medium]
> Does redefining operating-range-celsius as the wider discharging range
> and restricting charging with an optional charge-range-celsius fail open
> on older kernels and existing charger drivers?

I disagree. It's not redefining; it's spelling out the meaning of the
property as designed. Operating range is distinct from charging range,
and this patch makes the distinction explicit.

> If a devicetree widens operating-range-celsius to the discharging range
> (such as -30 to 50 C) and relies on charge-range-celsius (0 to 45 C) to
> bound charging, any kernel or driver that ignores charge-range-celsius
> will charge across the full discharging range.

This only means the affected kernels/drivers need fixing. Operating
range is a range outside which ANY battery operation must cease, so by
construction, so it's the superset of the charge and discharge ranges.

> In the current tree, smb347_get_battery_info() and
> ab8500_chargalg_check_temp() still program hard charging cutoffs from
> info->temp_min and info->temp_max (operating-range-celsius).  Charging
> cells outside their rated range risks lithium plating or thermal damage.
>
> power_supply_battery_info_get_prop() also exposes info->temp_min and
> info->temp_max via sysfs temp_min and temp_max, which
> Documentation/ABI/testing/sysfs-class-power defines as charging limits.
>
> Adding a separate discharging range property while keeping
> operating-range-celsius as the charging limit would fail closed instead.

That would only make it confusing IMO. @Sebastian, your call: you're
the power supply guru :)

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-battery-=
charge-temp-range-v2-0-63894c48af54@flipper.net?part=3D1

Best regards,
Alexey
