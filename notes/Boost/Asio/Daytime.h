#pragma once

#include <string>
#include <ctime>

static std::string daytime()
{
  //std::time_t now = std::time(nullptr);
  //return std::ctime(&now);

  std::time_t now = std::time(nullptr);
  std::array<char, 26> buf{};

#ifdef _WIN32
  ctime_s(buf.data(), buf.size(), &now);
#else
  ctime_r(&now, buf.data());
#endif

  return std::string(buf.data());
}
